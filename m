From: "DarkJaguar91" <DarkJaguar91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] polymath: init at 1.4.0.7
Date: Sat, 28 Feb 2026 06:19:03 +0000
Message-ID: <495100.rc2867124304@nixpkgs.nixlore.dev>
In-Reply-To: <495100.rc2867113145@nixpkgs.nixlore.dev>
References: <495100@nixpkgs.nixlore.dev> <495100.rc2867113145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495100#discussion_r2867124304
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

Fair, I meant to use it in the package URL in the `fetchUrl` where the arch is (at the end)

Do you believe this to be necessary? or should I just remove it?
