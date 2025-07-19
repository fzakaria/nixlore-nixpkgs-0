From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simdutf: 7.3.2 -> 7.3.3
Date: Sat, 19 Jul 2025 13:04:29 +0000
Message-ID: <425618.c3092341296@nixpkgs.nixlore.dev>
In-Reply-To: <425618@nixpkgs.nixlore.dev>
References: <425618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425618#issuecomment-3092341296
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like ladybird is broken in master as well. I think it was #417080

```
CMake Error in Libraries/LibGfx/CMakeLists.txt:
  Imported target "avif" includes non-existent path

    "/nix/store/haaq8xdpnm7sir968pfsfdzq9qxhhy1d-libavif-1.3.0/include"

  in its INTERFACE_INCLUDE_DIRECTORIES.  Possible reasons include:

  * The path was deleted, renamed, or moved to another location.

  * An install or uninstall procedure did not complete successfully.

  * The installation package was faulty and references files it does not
  provide.
```
