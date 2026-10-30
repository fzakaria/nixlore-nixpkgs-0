From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xxhash: 0.8.3 -> 0.8.4
Date: Fri, 30 Oct 2026 12:47:04 +0000
Message-ID: <573820.rc4423756286@nixpkgs.nixlore.dev>
In-Reply-To: <573820.patch.f7858d10d773@nixpkgs.nixlore.dev>
References: <573820@nixpkgs.nixlore.dev> <573820.patch.f7858d10d773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573820#discussion_r4423756286
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xx/xxhash/package.nix b/pkgs/by-name/xx/xxhash/package.nix
> @@ -7,23 +7,22 @@
> [...]
> +  version = "0.8.4";
>    __structuredAttrs = true;
>    strictDeps = true;
>  
>    src = fetchFromGitHub {
>      owner = "Cyan4973";
>      repo = "xxHash";
>      rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
