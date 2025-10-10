From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-ldap: 3.4.4 -> 3.4.5
Date: Fri, 10 Oct 2025 23:00:42 +0000
Message-ID: <450778.rc2422227887@nixpkgs.nixlore.dev>
In-Reply-To: <450778.patch.8619190cc709@nixpkgs.nixlore.dev>
References: <450778@nixpkgs.nixlore.dev> <450778.patch.8619190cc709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450778#discussion_r2422227887
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-ldap/default.nix b/pkgs/development/python-modules/python-ldap/default.nix
> @@ -23,21 +22,20 @@
> [...]
> -    hash = "sha256-v1cWoRGxbvvFnHqnwoIfmiQQcxfaA8Bf3+M5bE5PtuU=";
> +    hash = "sha256-olRu5HacRKaAcNbQczA+UCbDxhySUOO7qH0KdWlSbT0=";
>    };
>  
>    build-system = [
>      distutils
>      setuptools
> +    setuptools-scm

```suggestion
```
https://github.com/python-ldap/python-ldap/pull/597
