From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprproxlock: init at 0.1.1
Date: Fri, 05 Dec 2025 15:03:56 +0000
Message-ID: <464260.rc2592999626@nixpkgs.nixlore.dev>
In-Reply-To: <464260.patch.1ccac2805fa1@nixpkgs.nixlore.dev>
References: <464260@nixpkgs.nixlore.dev> <464260.patch.1ccac2805fa1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464260#discussion_r2592999626
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprproxlock/package.nix b/pkgs/by-name/hy/hyprproxlock/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    dbus
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    homepage = "https://github.com/Da4ndo/hyprproxlock";
> +    longDescription = "A proximity-based daemon for Hyprland that triggers screen locking and unlocking through hyprlock based on Bluetooth device proximity.";

```suggestion
    description = "Proximity-based daemon for Hyprland that triggers screen locking and unlocking through hyprlock based on Bluetooth device proximity";
    longDescription = ''
      A proximity-based daemon for Hyprland that triggers screen locking and unlocking through hyprlock based on Bluetooth device proximity.
      It monitors connected devices' signal strength to automatically control your screen lock state.
    '';
```

`description` is necessary, and requires leading quantifiers and sentence-ending punctuation removed. `longDescription` is usually used for adding more content and not required. Adding it is just a small suggestion.
