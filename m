From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pywiim: init at 2.3.7; music-assistant: add pywiim to wiim provider; music-assistant: add tebriel as maintainer
Date: Wed, 30 Sep 2026 11:25:57 +0000
Message-ID: <564967.rc4144033989@nixpkgs.nixlore.dev>
In-Reply-To: <564967@nixpkgs.nixlore.dev>
References: <564967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564967#discussion_r4144033989
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/music-assistant.nix b/nixos/tests/music-assistant.nix
> @@ -5,7 +5,10 @@
>  
>  {
>    name = "music-assistant";
> -  meta.maintainers = with lib.maintainers; [ hexa ];
> +  meta.maintainers = with lib.maintainers; [
> +    hexa
> +    tebriel

This is now taken from the package, please remove.
