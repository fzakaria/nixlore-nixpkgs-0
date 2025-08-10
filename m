From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] comaps: init at 2025.07.23-4
Date: Sun, 10 Aug 2025 17:24:04 +0000
Message-ID: <432574.rc2265370496@nixpkgs.nixlore.dev>
In-Reply-To: <432574.patch.4e63f2b83a92@nixpkgs.nixlore.dev>
References: <432574@nixpkgs.nixlore.dev> <432574.patch.4e63f2b83a92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432574#discussion_r2265370496
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/comaps/package.nix b/pkgs/by-name/co/comaps/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +    icu
> +    freetype
> +    pugixml
> +    xorg.libXrandr
> +    xorg.libXinerama
> +    xorg.libXcursor
> +    gflags
> +    jansson

@getchoo could you help me with this cmake error? not sure if the problem is on the comaps side or on the jansson side

```
CMake Error at /nix/store/dgi6ya7y54fbfmc1m02qcpkhc42jv3g9-jansson-2.14-dev/lib/cmake/jansson/janssonTargets.cmake:83 (message):
  The imported target "jansson::jansson" references the file

     "/nix/store/dgi6ya7y54fbfmc1m02qcpkhc42jv3g9-jansson-2.14-dev/lib/libjansson.so.4.14.0"

  but this file does not exist.  Possible reasons include:

  * The file was deleted, renamed, or moved to another location.

  * An install or uninstall procedure did not complete successfully.

  * The installation package was faulty and contained

     "/nix/store/dgi6ya7y54fbfmc1m02qcpkhc42jv3g9-jansson-2.14-dev/lib/cmake/jansson/janssonTargets.cmake"

  but not all the files it references.

Call Stack (most recent call first):
  /nix/store/dgi6ya7y54fbfmc1m02qcpkhc42jv3g9-jansson-2.14-dev/lib/cmake/jansson/janssonConfig.cmake:27 (include)
  CMakeLists.txt:191 (find_package)
```
