From: "Myzel394" <Myzel394@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deck-app: init at 1.4.5
Date: Sun, 12 Apr 2026 13:41:45 +0000
Message-ID: <505988.rc3069535524@nixpkgs.nixlore.dev>
In-Reply-To: <505988.rc3069508310@nixpkgs.nixlore.dev>
References: <505988@nixpkgs.nixlore.dev> <505988.rc3069508310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505988#discussion_r3069535524
X-GitHub-Login: Myzel394
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deck-app/package.nix b/pkgs/by-name/de/deck-app/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Deck is a modern, native, privacy-first clipboard manager for macOS.";
> +    homepage = "https://deckclip.app/";
> +    changelog = "https://github.com/yuzeguitarist/Deck/releases/tag/v${finalAttrs.version}";
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +    platforms = [ "aarch64-darwin" ];

I couldn't test this as I don't have an Intel Mac, but I'll add it :)
