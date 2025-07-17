From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kiro: init at 0.2.13
Date: Thu, 17 Jul 2025 19:20:39 +0000
Message-ID: <425607.rc2214110337@nixpkgs.nixlore.dev>
In-Reply-To: <425607.rc2213970663@nixpkgs.nixlore.dev>
References: <425607@nixpkgs.nixlore.dev> <425607.rc2213970663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425607#discussion_r2214110337
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kiro/package.nix b/pkgs/by-name/ki/kiro/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  meta = {
> +    description = "The AI IDE for prototype to production built on VSCode";
> +    homepage = "https://kiro.dev";
> +    license = lib.licenses.unfree;
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +    maintainers = with lib.maintainers; [ ];
> +    platforms = [ "x86_64-linux" ];

Happened to have the download page open:
MacOS Apple Silicon: https://prod.download.desktop.kiro.dev/releases/202507161958-Kiro-dmg-darwin-arm64.dmg
MacOS Intel: https://prod.download.desktop.kiro.dev/releases/202507162010-Kiro-dmg-darwin-x64.dmg
