From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release.nix: use names of jobs instead of jobs
Date: Thu, 19 Nov 2026 12:26:31 +0000
Message-ID: <590279.rc4628682967@nixpkgs.nixlore.dev>
In-Reply-To: <590279.rc4628299786@nixpkgs.nixlore.dev>
References: <590279@nixpkgs.nixlore.dev> <590279.rc4628299786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590279#discussion_r4628682967
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/release-combined.nix b/nixos/release-combined.nix
> @@ -48,6 +48,7 @@ rec {
>      import ../pkgs/top-level/release.nix {
>        inherit supportedSystems;
>        nixpkgs = nixpkgsSrc;
> +      jobsetPrefix = "nixpkgs";

Release small doesn't build the `tested` job so its none effective their.
