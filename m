From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gz-cmake: 4.2.0 -> 5.0.0, gz-utils: 3.1.1 -> 4.0.0
Date: Sat, 06 Dec 2025 11:24:57 +0000
Message-ID: <467775.rc2594746622@nixpkgs.nixlore.dev>
In-Reply-To: <467775.rc2594670646@nixpkgs.nixlore.dev>
References: <467775@nixpkgs.nixlore.dev> <467775.rc2594670646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467775#discussion_r2594746622
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-utils/package.nix b/pkgs/by-name/gz/gz-utils/package.nix
> @@ -5,7 +5,7 @@
>  
>    # nativeBuildInputs
>    cmake,
> -  gz-cmake,
> +  gz-cmake4, # currently, gz-utils is dependent on gz-cmake4

I'm not being a smart aleck. I really do know better!
```sh
warning: Git tree '/home/ulysses/projects/nix/nixpkgs' is dirty
this derivation will be built:
  /nix/store/cmwsa088kjkwk87cxcxcfaba24v0afbl-gz-utils-4.0.0.drv
building '/nix/store/cmwsa088kjkwk87cxcxcfaba24v0afbl-gz-utils-4.0.0.drv'...
error: Cannot build '/nix/store/cmwsa088kjkwk87cxcxcfaba24v0afbl-gz-utils-4.0.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/d3j05gi34015dp0d8cwq3gh9n8fqvasn-gz-utils-4.0.0
         /nix/store/vx971a1mx48mgacpd7yqjw4jcva3mjvf-gz-utils-4.0.0-doc
       Last 25 log lines:
       > -- Detecting C compile features
       > -- Detecting C compile features - done
       > -- Detecting CXX compiler ABI info
       > -- Detecting CXX compiler ABI info - done
       > -- Check for working CXX compiler: /nix/store/vr15iyyykg9zai6fpgvhcgyw7gckl78w-gcc-wrapper-14.3.0/bin/g++ - skipped
       > -- Detecting CXX compile features
       > -- Detecting CXX compile features - done
       > CMake Error at CMakeLists.txt:12 (find_package):
       >   By not providing "Findgz-cmake4.cmake" in CMAKE_MODULE_PATH this project
       >   has asked CMake to find a package configuration file provided by
       >   "gz-cmake4", but CMake did not find one.
       >
       >   Could not find a package configuration file provided by "gz-cmake4" with
       >   any of the following names:
       >
       >     gz-cmake4Config.cmake
       >     gz-cmake4-config.cmake
       >
       >   Add the installation prefix of "gz-cmake4" to CMAKE_PREFIX_PATH or set
       >   "gz-cmake4_DIR" to a directory containing one of the above files.  If
       >   "gz-cmake4" provides a separate development package or SDK, be sure it has
       >   been installed.
       >
       > 
       > -- Configuring incomplete, errors occurred!
       For full logs, run:
         nix log /nix/store/cmwsa088kjkwk87cxcxcfaba24v0afbl-gz-utils-4.0.0.drv
```
