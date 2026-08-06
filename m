From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lix: boost is required to build against lix/libutil
Date: Thu, 06 Aug 2026 06:54:43 +0000
Message-ID: <548536.c5201393057@nixpkgs.nixlore.dev>
In-Reply-To: <548536@nixpkgs.nixlore.dev>
References: <548536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548536#issuecomment-5201393057
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nope, dependent build do not get boost as buildInputs from the pkg-config, we need the propagatedBuildInputs.

Upstream carried the same issue: sent it there too https://gerrit.lix.systems/c/lix/+/6254
