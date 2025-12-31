From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protege-distribution: 5.6.3 -> 5.6.8
Date: Wed, 31 Dec 2025 17:06:04 +0000
Message-ID: <474502.rc2655666395@nixpkgs.nixlore.dev>
In-Reply-To: <474502.patch.4cba3728a413@nixpkgs.nixlore.dev>
References: <474502@nixpkgs.nixlore.dev> <474502.patch.4cba3728a413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474502#discussion_r2655666395
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protege-distribution/package.nix b/pkgs/by-name/pr/protege-distribution/package.nix
> @@ -1,89 +1,178 @@
> [...]
>  
>      runHook postInstall
>    '';
>  
>    desktopItems = [
>      (makeDesktopItem {
> -      name = "Protege";
> +      name = pname;

Re-using pname is an anti pattern.

Also this was before Proteege and now protege-distribution which could be an error from my point of view.
