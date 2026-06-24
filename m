From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telegram-desktop: fix missing build dependency (darwin)
Date: Wed, 24 Jun 2026 09:11:05 +0000
Message-ID: <534779.c4787667563@nixpkgs.nixlore.dev>
In-Reply-To: <534779@nixpkgs.nixlore.dev>
References: <534779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534779#issuecomment-4787667563
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reads to me like it should go to nativeBuildInputs and also it seems to be only needed on darwin, so we should use a conidition based on that.
