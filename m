From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] anki: 25.09.4 -> 26.08, fix build
Date: Mon, 27 Jul 2026 20:22:04 +0000
Message-ID: <545869.rc3660634445@nixpkgs.nixlore.dev>
In-Reply-To: <545869.patch.f4a63abfbf46@nixpkgs.nixlore.dev>
References: <545869@nixpkgs.nixlore.dev> <545869.patch.f4a63abfbf46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545869#discussion_r3660634445
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anki/package.nix b/pkgs/by-name/an/anki/package.nix
> @@ -158,6 +157,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
>      # Remove after upstream updates to Yarn 4.14
>      # https://github.com/ankitects/anki/blob/main/package.json#L99
>      ./patches/yarn-4.14-support.patch
> +

```suggestion
```
no random whitespace changes please
