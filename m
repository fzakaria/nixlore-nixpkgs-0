From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aseprite: 1.3.13 -> 1.3.16.1
Date: Sun, 28 Dec 2025 15:46:38 +0000
Message-ID: <474744.rc2649775642@nixpkgs.nixlore.dev>
In-Reply-To: <474744.rc2649637516@nixpkgs.nixlore.dev>
References: <474744@nixpkgs.nixlore.dev> <474744.rc2649637516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474744#discussion_r2649775642
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/aseprite/package.nix b/pkgs/by-name/as/aseprite/package.nix
> @@ -167,7 +166,8 @@ clangStdenv.mkDerivation (finalAttrs: {
>                  - Pixel-art specific tools like filled Contour, Polygon, Shading mode, etc.
>                  - Onion skinning.
>      '';
> -    maintainers = [
> +    maintainers = with lib.maintainers; [
> +      iamanaws

Sorry, I miss that, didn't want to add myself as maintainer. Done
