From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencode: 0.6.3 -> 0.6.4
Date: Sat, 06 Sep 2025 07:34:40 +0000
Message-ID: <440598.rc2326609552@nixpkgs.nixlore.dev>
In-Reply-To: <440598.patch.22ffa9326a2f@nixpkgs.nixlore.dev>
References: <440598@nixpkgs.nixlore.dev> <440598.patch.22ffa9326a2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440598#discussion_r2326609552
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -44,6 +44,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>  
>      ldflags = [
>        "-s"
> +      "-w"

I think that it is not needed because `-s` implies `-w`:
https://tip.golang.org/doc/go1.22#linker
