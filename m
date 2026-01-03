From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] EXODUS: init at unstable-2025-03-31
Date: Sat, 03 Jan 2026 23:24:24 +0000
Message-ID: <476733.rc2659207783@nixpkgs.nixlore.dev>
In-Reply-To: <476733.patch.62fe2a152e27@nixpkgs.nixlore.dev>
References: <476733@nixpkgs.nixlore.dev> <476733.patch.62fe2a152e27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476733#discussion_r2659207783
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/EXODUS/package.nix b/pkgs/by-name/ex/EXODUS/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  '';
> +  meta = with lib; {
> +    description = "EXODUS - A TempleOS emulator";
> +    homepage = "https://github.com/nrootconauto/EXODUS";
> +    license = licenses.zlib;
> +    maintainers = with maintainers; [ matthewcroughan ];
> +    platforms = platforms.unix;
> +  };

```suggestion
  meta = {
    description = "Run templeOS emulator in userspace";
    homepage = "https://github.com/nrootconauto/EXODUS";
    license = lib.licenses.zlib;
    maintainers = with lib.maintainers; [ matthewcroughan ];
    platforms = platforms.unix;
  };
```
