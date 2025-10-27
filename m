From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hyperscan: cleanup, fix CMake 4 compatibility
Date: Mon, 27 Oct 2025 15:43:42 +0000
Message-ID: <455992.c3451992230@nixpkgs.nixlore.dev>
In-Reply-To: <455992@nixpkgs.nixlore.dev>
References: <455992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455992#issuecomment-3451992230
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @GaetanLepage doesnt build for me
>
> ```
>      > -- Performing Test CXX_UNUSED_LOCAL_TYPEDEFS
>        > -- Performing Test CXX_UNUSED_LOCAL_TYPEDEFS - Success
>        > -- Performing Test CXX_WUNUSED_VARIABLE
>        > -- Performing Test CXX_WUNUSED_VARIABLE - Success
>        > -- Performing Test CC_STRINGOP_OVERFLOW
>        > -- Performing Test CC_STRINGOP_OVERFLOW - Success
>        > -- Performing Test CXX_STRINGOP_OVERFLOW
>        > -- Performing Test CXX_STRINGOP_OVERFLOW - Success
>        > -- Building runtime for multiple microarchitectures
>        > -- Looking for mmap
>        > -- Looking for mmap - found
>        > -- Doxygen not found, unable to generate API reference
>        > -- Sphinx not found, unable to generate developer reference
>        > -- PCRE version 8.41 or above - building from source.
>        > CMake Error at pcre/CMakeLists.txt:79 (CMAKE_MINIMUM_REQUIRED):
>        >   Compatibility with CMake < 3.5 has been removed from CMake.
>        >
>        >   Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
>        >   to tell CMake that the project requires at least <min> but has been updated
>        >   to work with policies introduced by <max> or earlier.
>        >
>        >   Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.
>        >
>        >
>        > -- Configuring incomplete, errors occurred!
>        For full logs, run:
>          nix log /nix/store/vv165bvx7gip3bypxdss91x9s16ixf10-hyperscan-5.4.2.drv
> ```
Yes, it fails with `withStatic = true`, but I think this PR is still worth to merge.
https://github.com/NixOS/nixpkgs/pull/455992#issuecomment-3450378357
