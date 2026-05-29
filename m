From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proton-pass-cli: 2.1.0 -> 2.1.2
Date: Fri, 29 May 2026 23:33:45 +0000
Message-ID: <525714.rc3327401675@nixpkgs.nixlore.dev>
In-Reply-To: <525714.patch.8e5204a9de5c@nixpkgs.nixlore.dev>
References: <525714@nixpkgs.nixlore.dev> <525714.patch.8e5204a9de5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525714#discussion_r3327401675
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-pass-cli/package.nix b/pkgs/by-name/pr/proton-pass-cli/package.nix
> @@ -8,17 +8,21 @@
> [...]
>    versionCheckHook,
>    writeShellScript,
>  }:
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "proton-pass-cli";
> -  version = "2.1.0";
> +  version = "2.1.2";

```suggestion
  version = "2.1.2";
  
  __structuredAttrs = true;
  strictDeps = true;
```
while we're at it.
