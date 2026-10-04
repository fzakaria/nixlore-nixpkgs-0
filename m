From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pywiim: init at 2.3.7; music-assistant: add pywiim to wiim provider; music-assistant: add tebriel as maintainer
Date: Sun, 04 Oct 2026 20:55:04 +0000
Message-ID: <564967.rc4179285462@nixpkgs.nixlore.dev>
In-Reply-To: <564967.rc4144035246@nixpkgs.nixlore.dev>
References: <564967@nixpkgs.nixlore.dev> <564967.rc4144035246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564967#discussion_r4179285462
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
> @@ -350,6 +350,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
>      maintainers = with lib.maintainers; [
>        hexa
>        emilylange
> +      tebriel

I want for now get a feeling how much work music assistant is and how to coordinate things and so, but I am very happy to review and merge any provider related PRs.
