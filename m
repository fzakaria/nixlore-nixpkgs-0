From: "DarkJaguar91" <DarkJaguar91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] polymath: init at 1.4.0.7
Date: Sat, 28 Feb 2026 06:48:41 +0000
Message-ID: <495100.rc2867148612@nixpkgs.nixlore.dev>
In-Reply-To: <495100.rc2867113145@nixpkgs.nixlore.dev>
References: <495100@nixpkgs.nixlore.dev> <495100.rc2867113145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495100#discussion_r2867148612
X-GitHub-Login: DarkJaguar91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polymath/package.nix b/pkgs/by-name/po/polymath/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +    description = "Flux Keyboard Software: Polymath";
> +    homepage = "https://fluxkeyboard.com/";
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +    license = lib.licenses.unfree;
> +    maintainers = with lib.maintainers; [
> +      darkjaguar91
> +    ];
> +    platforms = lib.platforms.linux;

Checked their website, it seems they have a requirement currently for x68_64, so will add the platforms meta you suggested.
