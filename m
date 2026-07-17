From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cm-rgb: mark as broken
Date: Fri, 17 Jul 2026 07:57:02 +0000
Message-ID: <520688.rc3601392183@nixpkgs.nixlore.dev>
In-Reply-To: <520688.patch.03752b383e94@nixpkgs.nixlore.dev>
References: <520688@nixpkgs.nixlore.dev> <520688.patch.03752b383e94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520688#discussion_r3601392183
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cm-rgb/package.nix b/pkgs/by-name/cm/cm-rgb/package.nix
> @@ -55,5 +55,6 @@ python3Packages.buildPythonApplication rec {
>      license = lib.licenses.mit;
>      platforms = lib.platforms.all;
>      maintainers = [ ];
> +    broken = true;

If we keep the package:

```suggestion
    broken = true; # At runtime: AttributeError: 'Group' object has no attribute 'resultcallback'.
```

Maybe? I usually associate `broken` with "does not build", but that might be a me problem, so feel free to push back on that.
