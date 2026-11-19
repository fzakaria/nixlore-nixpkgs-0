From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release.nix: use names of jobs instead of jobs
Date: Thu, 19 Nov 2026 11:52:17 +0000
Message-ID: <590279.rc4628299786@nixpkgs.nixlore.dev>
In-Reply-To: <590279.patch.7df29f2aa0b3@nixpkgs.nixlore.dev>
References: <590279@nixpkgs.nixlore.dev> <590279.patch.7df29f2aa0b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590279#discussion_r4628299786
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/release-combined.nix b/nixos/release-combined.nix
> @@ -48,6 +48,7 @@ rec {
>      import ../pkgs/top-level/release.nix {
>        inherit supportedSystems;
>        nixpkgs = nixpkgsSrc;
> +      jobsetPrefix = "nixpkgs";

The same for release-small.nix?
