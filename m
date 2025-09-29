From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dumpyara: init at 1.1.0
Date: Mon, 29 Sep 2025 05:53:32 +0000
Message-ID: <443108.rc2386777781@nixpkgs.nixlore.dev>
In-Reply-To: <443108.r3278019613@nixpkgs.nixlore.dev>
References: <443108@nixpkgs.nixlore.dev> <443108.r3278019613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443108#discussion_r2386777781
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/dumpyara-unwrapped/package.nix b/pkgs/by-name/du/dumpyara-unwrapped/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  makeWrapperArgs = [
> +    "--prefix PATH : ${
> +      lib.makeBinPath [
> +        _7zz
> +        android-tools
> +        erofs-utils
> +      ]
> +    }"

```suggestion
    "--prefix"
    "PATH"
    ":"
    (lib.makeBinPath [
      _7zz
      android-tools
      erofs-utils
    ])
```
