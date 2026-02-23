From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitstatus: Add updateScript and drop with lib.maintainers
Date: Mon, 23 Feb 2026 05:22:01 +0000
Message-ID: <486618.rc2839122813@nixpkgs.nixlore.dev>
In-Reply-To: <486618.rc2760242266@nixpkgs.nixlore.dev>
References: <486618@nixpkgs.nixlore.dev> <486618.rc2760242266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486618#discussion_r2839122813
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitstatus/package.nix b/pkgs/by-name/gi/gitstatus/package.nix
> @@ -133,9 +135,9 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      homepage = "https://github.com/romkatv/gitstatus";
>      license = lib.licenses.gpl3Only;
> -    maintainers = with lib.maintainers; [
> -      mmlb
> -      SuperSandro2000
> +    maintainers = [
> +      lib.maintainers.mmlb
> +      lib.maintainers.SuperSandro2000

Well, technically I am only the maintainer of romkv variant but sure whatever
