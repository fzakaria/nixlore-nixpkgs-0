From: "AdrienCos" <AdrienCos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luciole: init at 2026-01-19
Date: Mon, 19 Jan 2026 13:27:34 +0000
Message-ID: <479390.rc2704776746@nixpkgs.nixlore.dev>
In-Reply-To: <479390.rc2704445087@nixpkgs.nixlore.dev>
References: <479390@nixpkgs.nixlore.dev> <479390.rc2704445087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479390#discussion_r2704776746
X-GitHub-Login: AdrienCos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/luciole/package.nix b/pkgs/by-name/lu/luciole/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  fetchzip,
> +}:
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "luciole";
> +  version = "1.0";
> +
> +  src = fetchzip {
> +    url = "https://luciole-vision.com/fonts/Luciole_webfonts.zip";

The project's website states: `You can download webfonts for web designers and developers.`

I've compared the TTF files between both ZIP files, and the webfont ones are about ~60KB larger, which leads me to think that they provide more symbols? As I intend to use this font in my IDE, it felt like the right move (note that I have not actually checked the contents of each TTF file, I'm not quite sure how to do it)
