From: "TerrorJack" <TerrorJack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] envoy: drop unused jdk blobs from deps tarball
Date: Mon, 01 Dec 2025 22:39:28 +0000
Message-ID: <466866.c3599263093@nixpkgs.nixlore.dev>
In-Reply-To: <466866@nixpkgs.nixlore.dev>
References: <466866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466866#issuecomment-3599263093
X-GitHub-Login: TerrorJack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shrinks the deps tarball to <2G and should allow hydra to build envoy, fixing #438433.
