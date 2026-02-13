From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opencode: 1.1.59 -> 1.1.65
Date: Fri, 13 Feb 2026 16:46:13 +0000
Message-ID: <490052.rc2805130325@nixpkgs.nixlore.dev>
In-Reply-To: <490052.patch.7eb641036599@nixpkgs.nixlore.dev>
References: <490052@nixpkgs.nixlore.dev> <490052.patch.7eb641036599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490052#discussion_r2805130325
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -166,6 +166,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      maintainers = with lib.maintainers; [
>        delafthi
>        graham33
> +      DuskyElf

Please, move this in a last commit named `opencode: add DuskyElf to maintainers`.
