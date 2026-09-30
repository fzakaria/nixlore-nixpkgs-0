From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pywiim: init at 2.3.7; music-assistant: add pywiim to wiim provider; music-assistant: add tebriel as maintainer
Date: Wed, 30 Sep 2026 18:06:06 +0000
Message-ID: <564967.rc4147778284@nixpkgs.nixlore.dev>
In-Reply-To: <564967.rc4144035940@nixpkgs.nixlore.dev>
References: <564967@nixpkgs.nixlore.dev> <564967.rc4144035940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564967#discussion_r4147778284
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/music-assistant/providers.nix b/pkgs/by-name/mu/music-assistant/providers.nix
> @@ -364,8 +364,9 @@
>      ];
>      wiim =
>        ps: with ps; [
> +        pywiim

Sorry, I don't understand this comment. `wiim` and `pywiim` are both required in the requirements.txt of music-assistant for this release. `pywiim` doesn't use `wiim`.
