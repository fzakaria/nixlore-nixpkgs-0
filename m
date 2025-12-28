From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aseprite: 1.3.13 -> 1.3.16.1
Date: Sun, 28 Dec 2025 11:17:33 +0000
Message-ID: <474744.rc2649637516@nixpkgs.nixlore.dev>
In-Reply-To: <474744.patch.c7a48a250932@nixpkgs.nixlore.dev>
References: <474744@nixpkgs.nixlore.dev> <474744.patch.c7a48a250932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474744#discussion_r2649637516
X-GitHub-Login: GaetanLepage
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

Please, move this in a separate commit (`aseprite: add iamanaws to maintainers`).
