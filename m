From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-sbx: 0.34.0 -> 0.35.0
Date: Sat, 11 Jul 2026 16:11:43 +0000
Message-ID: <540712.c4947511628@nixpkgs.nixlore.dev>
In-Reply-To: <540712@nixpkgs.nixlore.dev>
References: <540712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540712#issuecomment-4947511628
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wrote an update script that works here: https://github.com/NixOS/nixpkgs/compare/master...Skyb0rg007:nixpkgs:docker-sbx-update

Unfortunately the most recent Docker-Sandboxes release forgot to include the `aarch64-linux` build. I created an issue, but if it isn't fixed soon we can just mark the platform as broken.

Edit: the lack of aarch64-linux is intentional: [link](https://github.com/docker/sbx-releases/releases/tag/v0.35.0)
