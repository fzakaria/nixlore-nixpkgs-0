From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thorium-reader: init at 3.2.2
Date: Tue, 23 Sep 2025 01:39:07 +0000
Message-ID: <443639.rc2370791738@nixpkgs.nixlore.dev>
In-Reply-To: <443639.patch.639cede29296@nixpkgs.nixlore.dev>
References: <443639@nixpkgs.nixlore.dev> <443639.patch.639cede29296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443639#discussion_r2370791738
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/thorium-reader/package.nix b/pkgs/by-name/th/thorium-reader/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +      --set-default ELECTRON_IS_DEV 0 \
> +      --inherit-argv0
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Thorium Reader - EPUB reader";

```suggestion
    description = "EPUB reader";
```
