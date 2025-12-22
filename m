From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gpgmepp: fix installation of pkgconfig file and split outputs
Date: Mon, 22 Dec 2025 12:26:23 +0000
Message-ID: <472985.c3681886916@nixpkgs.nixlore.dev>
In-Reply-To: <472985@nixpkgs.nixlore.dev>
References: <472985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472985#issuecomment-3681886916
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`kdePackages.qpqme` fails now and works on `staging-next`

```
CMake Error in src/CMakeLists.txt:
  Imported target "Gpgmepp" includes non-existent path

    "/nix/store/cwgjx63gwbhr8lasdhkl11k6jx0yy6dv-gpgmepp-2.0.0/include"

  in its INTERFACE_INCLUDE_DIRECTORIES.
```

so quite a lot of packages fail then. I would appreciate if you could fix this here.
