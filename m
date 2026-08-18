From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] routersploit: fix build
Date: Tue, 18 Aug 2026 21:13:35 +0000
Message-ID: <553721.rc3807972713@nixpkgs.nixlore.dev>
In-Reply-To: <553721.patch.a5b6f697f1fc@nixpkgs.nixlore.dev>
References: <553721@nixpkgs.nixlore.dev> <553721.patch.a5b6f697f1fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553721#discussion_r3807972713
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/routersploit/package.nix b/pkgs/by-name/ro/routersploit/package.nix
> @@ -25,7 +25,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
>        pycryptodome
>        pysnmp
>        requests
> -      setuptools
> +      setuptools_80

You should not be pinning `setuptools` in dependencies.
```suggestion
      setuptools
      standard-pkg-resources
```
