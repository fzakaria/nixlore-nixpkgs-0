From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_validator-nu:_23.4.11-unstable-2023-12-18_?= =?utf-8?q?=E2=86=92_25.12.12?=
Date: Wed, 31 Dec 2025 15:49:45 +0000
Message-ID: <473999.rc2655577210@nixpkgs.nixlore.dev>
In-Reply-To: <473999.patch.f58602e54f25@nixpkgs.nixlore.dev>
References: <473999@nixpkgs.nixlore.dev> <473999.patch.f58602e54f25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473999#discussion_r2655577210
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/validator-nu/package.nix b/pkgs/by-name/va/validator-nu/package.nix
> @@ -12,67 +15,78 @@
> [...]
>  
>    installPhase = ''
>      runHook preInstall
>  
> -    mkdir -p "$out/bin" "$out/share/java"
> +    mkdir -p "$out/bin" "$out/share/java" "$out/share/man/man1"
>      mv build/dist/vnu.jar "$out/share/java/"
> +    mv docs/*.1 "$out/share/man/man1/"

```suggestion
    installManPage docs/*.1
```
