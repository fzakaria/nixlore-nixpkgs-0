From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperscan: add cmakeFlags for CMake >= 3.5
Date: Thu, 23 Oct 2025 19:41:01 +0000
Message-ID: <450025.c3438820769@nixpkgs.nixlore.dev>
In-Reply-To: <450025@nixpkgs.nixlore.dev>
References: <450025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450025#issuecomment-3438820769
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
2025-10-23T19:27:58.5490050Z hyperscan> -- PCRE version 8.41 or above - building from source.
2025-10-23T19:27:58.5544660Z hyperscan> CMake Error at pcre/CMakeLists.txt:79 (CMAKE_MINIMUM_REQUIRED):
2025-10-23T19:27:58.5599430Z hyperscan>   Compatibility with CMake < 3.5 has been removed from CMake.
2025-10-23T19:27:58.5658770Z hyperscan> 
2025-10-23T19:27:58.5675140Z hyperscan>   Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
2025-10-23T19:27:58.5776590Z hyperscan>   to tell CMake that the project requires at least <min> but has been updated
2025-10-23T19:27:58.5777670Z hyperscan>   to work with policies introduced by <max> or earlier.
2025-10-23T19:27:58.5881280Z hyperscan> 
2025-10-23T19:27:58.5983380Z hyperscan>   Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.
2025-10-23T19:27:58.6084970Z hyperscan> 
2025-10-23T19:27:58.6186050Z hyperscan> 
2025-10-23T19:27:58.6283720Z hyperscan> -- Configuring incomplete, errors occurred!
2025-10-23T19:27:58.6383340Z hyperscan> -- Looking for mmap - found
2025-10-23T19:27:58.6485130Z hyperscan> -- Doxygen not found, unable to generate API reference
2025-10-23T19:27:58.6587720Z hyperscan> -- Sphinx not found, unable to generate developer reference
2025-10-23T19:27:58.6846120Z error: Cannot build '/nix/store/mk9c9lf3l843giaqrxnmxlh8x913qz13-hyperscan-5.4.2.drv'.
2025-10-23T19:27:58.6846960Z        Reason: builder failed with exit code 1.
```
