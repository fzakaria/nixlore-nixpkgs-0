From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peertube: 8.1.8 -> 8.2.2
Date: Fri, 03 Jul 2026 16:56:27 +0000
Message-ID: <537906.rc3521112174@nixpkgs.nixlore.dev>
In-Reply-To: <537906.patch.195b95f5acea@nixpkgs.nixlore.dev>
References: <537906@nixpkgs.nixlore.dev> <537906.patch.195b95f5acea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537906#discussion_r3521112174
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/peertube/package.nix b/pkgs/by-name/pe/peertube/package.nix
> @@ -70,7 +75,6 @@ stdenv.mkDerivation (finalAttrs: {
>      runHook preBuild
>  
>      export HOME=$PWD

```suggestion
```
This can be dropped.
