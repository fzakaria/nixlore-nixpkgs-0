From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] batticonplus: init at 2.0.1
Date: Tue, 28 Oct 2025 11:29:32 +0000
Message-ID: <456171.rc2469173164@nixpkgs.nixlore.dev>
In-Reply-To: <456171.patch.6715f8f3f232@nixpkgs.nixlore.dev>
References: <456171@nixpkgs.nixlore.dev> <456171.patch.6715f8f3f232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456171#discussion_r2469173164
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/batticonplus/package.nix b/pkgs/by-name/ba/batticonplus/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = with lib; {
> +    description = "Lightweight battery status icon for the system tray and notifier (based on cbatticon)";
> +    mainProgram = "batticonplus";
> +    homepage = "https://github.com/artist4xlibre/batticonplus";
> +    license = licenses.gpl2;
> +    platforms = platforms.linux;

```suggestion
    platforms = lib.platforms.linux;
```
