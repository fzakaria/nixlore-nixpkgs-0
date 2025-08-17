From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rocmPackages.rocblas: rocblaslt error: Cannot read TensileLibrary_lazy_gfx1100.dat: No such file or directory
Date: Sun, 17 Aug 2025 16:28:03 +0000
Message-ID: <434280.c3194490818@nixpkgs.nixlore.dev>
In-Reply-To: <434280@nixpkgs.nixlore.dev>
References: <434280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434280#issuecomment-3194490818
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed the missing file exists on that branch so adding this issue to the Fixes list.

```
$ ls -lh /nix/store/cj5h6lkd8mjmxpmb7mvp823ixgsd04bk-hipblaslt-6.4.2-unstable-20250422/lib/hipblaslt/library/TensileLibrary_lazy_gfx1100.dat
-r--r--r-- 1 root root 34K Dec 31  1969 /nix/store/cj5h6lkd8mjmxpmb7mvp823ixgsd04bk-hipblaslt-6.4.2-unstable-20250422/lib/hipblaslt/library/TensileLibrary_lazy_gfx1100.dat
```
