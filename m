From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powerview: init at 2025.1.1
Date: Sun, 21 Sep 2025 12:57:18 +0000
Message-ID: <432590.rc2366219266@nixpkgs.nixlore.dev>
In-Reply-To: <432590.rc2267470521@nixpkgs.nixlore.dev>
References: <432590@nixpkgs.nixlore.dev> <432590.rc2267470521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432590#discussion_r2366219266
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/powerview/package.nix b/pkgs/by-name/po/powerview/package.nix
> @@ -0,0 +1,59 @@
> +{
> +  lib,
> +  python3,
> +  fetchFromGitHub,
> +}:
> +
> +python3.pkgs.buildPythonApplication rec {

I prefer `python3.pkgs`. If an override is needed then there are less changes compared to `python3Packages`. The docs says `python3Packages`, though.
