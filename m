From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buttplug-lite: init at 2.5.5
Date: Sun, 05 Apr 2026 19:28:54 +0000
Message-ID: <507021.rc3037257968@nixpkgs.nixlore.dev>
In-Reply-To: <507021.patch.1efb07b27cd4@nixpkgs.nixlore.dev>
References: <507021@nixpkgs.nixlore.dev> <507021.patch.1efb07b27cd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507021#discussion_r3037257968
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/buttplug-lite/package.nix b/pkgs/by-name/bu/buttplug-lite/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +  buildInputs = [
> +    libX11
> +    libGL
> +    libxcb
> +    libxkbcommon
> +    dbus.dev
> +    udev.dev
> +    openssl.dev

`dev` and `lib` outputs are already chosen automatically, if present
```suggestion
    dbus
    udev
    openssl
```
