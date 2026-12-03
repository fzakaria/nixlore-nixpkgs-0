From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openexr: 3.5.2 -> 3.5.4
Date: Thu, 03 Dec 2026 18:15:14 +0000
Message-ID: <589853.c7387851813@nixpkgs.nixlore.dev>
In-Reply-To: <589853@nixpkgs.nixlore.dev>
References: <589853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589853#issuecomment-7387851813
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even with that it still fails on 26.11:
```
WARNING: Minimum CMake version set as 'CMakeLists.txt' is less than 3.15. This is not supported by scikit-build-core; set manually or increase to avoid this warning.

ERROR Unmet dependencies (checked against /nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/bin/python3.14):
        build>=1.6.1
                wanted: >=1.6.1
                found: 1.5.1
        scikit-build-core>=1.1.1
                wanted: >=1.1.1
                found: 1.0.2
```
