From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pywiim: init at 2.3.7; music-assistant: add pywiim to wiim provider; music-assistant: add tebriel as maintainer
Date: Wed, 30 Sep 2026 18:12:24 +0000
Message-ID: <564967.rc4147833328@nixpkgs.nixlore.dev>
In-Reply-To: <564967.rc4144035246@nixpkgs.nixlore.dev>
References: <564967@nixpkgs.nixlore.dev> <564967.rc4144035246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564967#discussion_r4147833328
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
> @@ -350,6 +350,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
>      maintainers = with lib.maintainers; [
>        hexa
>        emilylange
> +      tebriel

It's now just you and me, if you'd prefer to leave me off I can remove myself. Having 2 maintainers seemed useful but I won't argue if you want just your own name on it.
