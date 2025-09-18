From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snowemu: init at 1.1.0
Date: Thu, 18 Sep 2025 00:10:46 +0000
Message-ID: <440511.rc2357069857@nixpkgs.nixlore.dev>
In-Reply-To: <440511.patch.213f7a3b1606@nixpkgs.nixlore.dev>
References: <440511@nixpkgs.nixlore.dev> <440511.patch.213f7a3b1606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440511#discussion_r2357069857
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snowemu/package.nix b/pkgs/by-name/sn/snowemu/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +    '';
> +    homepage = "https://snowemu.com/";
> +    changelog = "https://github.com/twvd/snow/releases/tag/v${version}";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ nulleric ];
> +    platforms = platforms.linux;
> +    mainProgram = "snowemu";
> +  };

```suggestion
  meta = {
    description = "Snow Macintosh emulator";
    longDescription = ''
      Snow emulates classic (Motorola 680x0-based) Macintosh computers. It features a graphical user interface to operate the emulated machine and provides extensive debugging capabilities. The aim of this project is to emulate the Macintosh on a hardware-level as much as possible, as opposed to emulators that patch the ROM or intercept system calls.
      It currently emulates the Macintosh 128K, Macintosh 512K, Macintosh Plus, Macintosh SE, Macintosh Classic and Macintosh II.
    '';
    homepage = "https://snowemu.com/";
    changelog = "https://github.com/twvd/snow/releases/tag/v${version}";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ nulleric ];
    platforms = lib.platforms.linux;
    mainProgram = "snowemu";
  };
```
