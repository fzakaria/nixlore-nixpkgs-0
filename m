From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] romm: init at 5.1.0; nixos/romm: init
Date: Tue, 11 Aug 2026 10:47:26 +0000
Message-ID: <547607.rc3757258028@nixpkgs.nixlore.dev>
In-Reply-To: <547607.patch.182fe7c059e2@nixpkgs.nixlore.dev>
References: <547607@nixpkgs.nixlore.dev> <547607.patch.182fe7c059e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547607#discussion_r3757258028
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rahasher/package.nix b/pkgs/by-name/ra/rahasher/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +      RetroAchievements (via the bundled rcheevos library), so you can look
> +      up or verify RetroAchievements-compatible hashes for your ROM
> +      collection from the command line. It's a CLI-friendly derivative of
> +      RALibretro's built-in hasher, and supports CHD disc images.
> +    '';
> +    homepage = "https://github.com/LeXofLeviafan/RAHasher";
> +    changelog = "https://github.com/LeXofLeviafan/RAHasher/releases/tag/${finalAttrs.version}";
> +    license = lib.licenses.gpl3Only;

```suggestion
    license = lib.licenses.gpl3Plus;
```

> RALibretro is free software: you can redistribute it and/or modify
it under the terms of the GNU General Public License as published by
the Free Software Foundation, either version 3 of the License, **or
(at your option) any later version.**

https://github.com/LeXofLeviafan/RAHasher/blob/develop/src/Emulator.cpp
