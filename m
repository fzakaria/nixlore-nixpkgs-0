From: "mhdask" <mhdask@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] balatro-mod-manager: init at 0.4.0
Date: Mon, 09 Feb 2026 21:26:40 +0000
Message-ID: <488158.rc2784605142@nixpkgs.nixlore.dev>
In-Reply-To: <488158.rc2778396826@nixpkgs.nixlore.dev>
References: <488158@nixpkgs.nixlore.dev> <488158.rc2778396826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488158#discussion_r2784605142
X-GitHub-Login: mhdask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/balatro-mod-manager/package.nix b/pkgs/by-name/ba/balatro-mod-manager/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +    install -Dm644 src-tauri/icons/128x128.png $out/share/icons/hicolor/128x128/apps/balatro-mod-manager.png
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "A mod manager for the game Balatro";
> +    homepage = "https://github.com/skyline69/balatro-mod-manager";
> +    license = licenses.gpl3;

Fixed in latest commit
