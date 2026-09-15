From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: only build tests that can work on current feature flags
Date: Tue, 15 Sep 2026 23:06:13 +0000
Message-ID: <541437.rc4020985974@nixpkgs.nixlore.dev>
In-Reply-To: <541437.patch.f6fd1ae79f5b@nixpkgs.nixlore.dev>
References: <541437@nixpkgs.nixlore.dev> <541437.patch.f6fd1ae79f5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541437#discussion_r4020985974
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gd/gdal/package.nix b/pkgs/by-name/gd/gdal/package.nix

```suggestion
    }
    // lib.filterAttrs (n: _: hasPrefix "use" n) args;
```
