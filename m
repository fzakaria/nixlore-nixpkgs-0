From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buttplug-lite: init at 2.5.5
Date: Sun, 05 Apr 2026 19:40:26 +0000
Message-ID: <507021.rc3037269179@nixpkgs.nixlore.dev>
In-Reply-To: <507021.rc3037257968@nixpkgs.nixlore.dev>
References: <507021@nixpkgs.nixlore.dev> <507021.rc3037257968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507021#discussion_r3037269179
X-GitHub-Login: ToasterUwU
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

Yup, works without. Earlier i tried that as well but it failed, but that might have been because of something else
