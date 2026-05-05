From: "MysteryBlokHed" <MysteryBlokHed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentabletdriver-bin: init at 0.6.7
Date: Tue, 05 May 2026 02:49:16 +0000
Message-ID: <516713.rc3185766452@nixpkgs.nixlore.dev>
In-Reply-To: <516713.patch.9324f36d26b7@nixpkgs.nixlore.dev>
References: <516713@nixpkgs.nixlore.dev> <516713.patch.9324f36d26b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516713#discussion_r3185766452
X-GitHub-Login: MysteryBlokHed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opentabletdriver-bin/package.nix b/pkgs/by-name/op/opentabletdriver-bin/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    changelog = "https://github.com/OpenTabletDriver/OpenTabletDriver/releases/tag/v${finalAttrs.version}";
> +    description = "Open source, cross-platform, user-mode tablet driver";
> +    homepage = "https://opentabletdriver.net/";
> +    license = lib.licenses.lgpl3Plus;
> +    mainProgram = "otd";
> +    maintainers = with lib.maintainers; [ MysteryBlokHed ];
> +    platforms = lib.platforms.darwin;
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];

Since this is a .NET app, might it make sense to add (or replace this with) `binaryBytecode`?
