From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filius: init at 2.9.4
Date: Tue, 12 Aug 2025 20:06:26 +0000
Message-ID: <429463.rc2271068610@nixpkgs.nixlore.dev>
In-Reply-To: <429463.rc2266844930@nixpkgs.nixlore.dev>
References: <429463@nixpkgs.nixlore.dev> <429463.rc2266844930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429463#discussion_r2271068610
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filius/package.nix b/pkgs/by-name/fi/filius/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +      are designed to support discovery-based learning in particular.
> +    '';
> +    license = with lib.licenses; [
> +      gpl2Only
> +      gpl3Only
> +    ];
> +    maintainers = with lib.maintainers; [ annaaurora ];
> +    platforms = lib.platforms.all;

hm, but it is packaged specifically for Xorg/wayland + freedesktop…
