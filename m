From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.datalab-platform: 1.2.2 -> 1.4.1
Date: Thu, 12 Nov 2026 14:39:17 +0000
Message-ID: <586824.rc4551871905@nixpkgs.nixlore.dev>
In-Reply-To: <586824.rc4551738213@nixpkgs.nixlore.dev>
References: <586824@nixpkgs.nixlore.dev> <586824.rc4551738213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586824#discussion_r4551871905
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datalab-platform/default.nix b/pkgs/development/python-modules/datalab-platform/default.nix
> @@ -82,18 +89,22 @@ buildPythonPackage (finalAttrs: {
> [...]
> +    datalab-capsule
>      fastapi
>      guidata
> +    jedi
>      numpy
>      packaging
>      pandas
> +    pip

```
┃        > Checking runtime dependencies for datalab_platform-1.4.0-py3-none-any.whl
┃        >   - pip not installed
```

When removed.
