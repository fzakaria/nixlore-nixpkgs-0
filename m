From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] {python3packages.py,}meshlab: 2023.12 -> 2025.07 + use system dependencies , and update dependencies
Date: Wed, 24 Sep 2025 12:26:42 +0000
Message-ID: <445078.rc2375616930@nixpkgs.nixlore.dev>
In-Reply-To: <445078.patch.ae49f7f97644@nixpkgs.nixlore.dev>
References: <445078@nixpkgs.nixlore.dev> <445078.patch.ae49f7f97644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445078#discussion_r2375616930
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12187,11 +12187,6 @@ with pkgs;
>      llvmPackages = llvmPackages_18;

```suggestion
```

meshlab should compatible with LLVM 19 (default value of llvmPackages) now since #427236 got merged
