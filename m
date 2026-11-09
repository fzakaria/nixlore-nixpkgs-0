From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] xtb/Grimme updates
Date: Mon, 09 Nov 2026 22:27:06 +0000
Message-ID: <585531.r5833724469@nixpkgs.nixlore.dev>
In-Reply-To: <585531@nixpkgs.nixlore.dev>
References: <585531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585531#pullrequestreview-5833724469
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The CP2K build fails:
```
CMake Error at CMakeLists.txt:682 (find_package):
  Could not find a configuration file for package "Libxc" that is compatible
  with requested version "7.1".

  The following configuration files were considered but not accepted:

    /nix/store/q011xg6k663sk75p2c8saiij55r355c4-libxc-7.0.0-dev/lib/cmake/Libxc/LibxcConfig.cmake, version: 7.0.0
      The version found is not compatible with the version requested.
```
