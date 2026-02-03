From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] codex: 0.92.0 -> 0.111.0
Date: Tue, 03 Feb 2026 21:58:34 +0000
Message-ID: <486323.rc2761175840@nixpkgs.nixlore.dev>
In-Reply-To: <486323.patch.3707ee77bca5@nixpkgs.nixlore.dev>
References: <486323@nixpkgs.nixlore.dev> <486323.patch.3707ee77bca5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486323#discussion_r2761175840
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
> @@ -99,8 +99,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      license = lib.licenses.asl20;
>      mainProgram = "codex";
>      maintainers = with lib.maintainers; [
> -      malo
>        delafthi
> +      jeafleohj
> +      malo

Add this to the maintainer commit too.
