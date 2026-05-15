From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macaulay2: add darwin support
Date: Fri, 15 May 2026 21:44:21 +0000
Message-ID: <519802.rc3251157508@nixpkgs.nixlore.dev>
In-Reply-To: <519802.patch.3f09f048f14d@nixpkgs.nixlore.dev>
References: <519802@nixpkgs.nixlore.dev> <519802.patch.3f09f048f14d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519802#discussion_r3251157508
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/macaulay2/package.nix b/pkgs/by-name/ma/macaulay2/package.nix

```suggestion
      --prefix ${if stdenv.hostPlatform.isDarwin then "DYLD_LIBRARY_PATH" else "LD_LIBRARY_PATH"} : ${
```
