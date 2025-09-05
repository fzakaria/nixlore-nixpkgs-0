From: "ojsef39" <ojsef39@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang: not pulled from cache using nixos-unstable instead of nixpks-unstable
Date: Fri, 05 Sep 2025 12:27:41 +0000
Message-ID: <440352.c3258178636@nixpkgs.nixlore.dev>
In-Reply-To: <440352@nixpkgs.nixlore.dev>
References: <440352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440352#issuecomment-3258178636
X-GitHub-Login: ojsef39
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

quick update, i just looked into nix-tree and there i can see 19.1.7 so ig it was copied from cache, interesting

edit: i can confirm that this works by going back to nixos-unstable, then it will try to build it locally again. then again using nixpkgs-unstable works perfectly fine for some reason IF i disable podman/podman-compose (different issue ig)
