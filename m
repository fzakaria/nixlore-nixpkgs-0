From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frame-media-converter: init at 0.31.1
Date: Thu, 30 Jul 2026 13:56:50 +0000
Message-ID: <541119.rc3683271446@nixpkgs.nixlore.dev>
In-Reply-To: <541119.patch.4d4f52ab65fa@nixpkgs.nixlore.dev>
References: <541119@nixpkgs.nixlore.dev> <541119.patch.4d4f52ab65fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541119#discussion_r3683271446
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/frame-media-converter/package.nix b/pkgs/by-name/fr/frame-media-converter/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +    changelog = "https://github.com/66HEX/frame/blob/${finalAttrs.version}/CHANGELOG.md";
> +    license = lib.licenses.gpl3Plus;
> +    mainProgram = "frame";
> +    maintainers = [ lib.maintainers._66HEX ];
> +    platforms = [
> +      "x86_64-linux"
> +      "aarch64-linux"
> +    ];

```suggestion
    platforms = lib.platforms.linux;
```
Would this work?
