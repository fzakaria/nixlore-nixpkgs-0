From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ieda: 0-unstable-2025-06-30 -> 0.1.0-unstable-2025-09-10
Date: Thu, 23 Oct 2025 13:31:49 +0000
Message-ID: <441702.rc2455152098@nixpkgs.nixlore.dev>
In-Reply-To: <441702.patch.6016da54d8a4@nixpkgs.nixlore.dev>
References: <441702@nixpkgs.nixlore.dev> <441702.patch.6016da54d8a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441702#discussion_r2455152098
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ie/ieda/package.nix b/pkgs/by-name/ie/ieda/package.nix
> @@ -108,6 +106,8 @@ stdenv.mkDerivation {
>      gmp
>      tcl
>      zlib
> +    curl
> +    tbb_2022

```suggestion
    onetbb
```
