From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nzbhydra2: 8.9.0 -> 9.1.1
Date: Sat, 17 Oct 2026 00:41:13 +0000
Message-ID: <574030.rc4300533498@nixpkgs.nixlore.dev>
In-Reply-To: <574030.patch.327474cf0b7d@nixpkgs.nixlore.dev>
References: <574030@nixpkgs.nixlore.dev> <574030.patch.327474cf0b7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574030#discussion_r4300533498
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nz/nzbhydra2/package.nix b/pkgs/by-name/nz/nzbhydra2/package.nix
> @@ -65,12 +90,19 @@ maven.buildMavenPackage rec {
>      makeWrapper
>    ];
>  
> +  # Maven expects the UI bundle in `core/target/classes/static/react`; the tests of `core` check for it.

```suggestion
```
