From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libhwy: split in several outputs and enable shared libs
Date: Thu, 10 Sep 2026 17:55:46 +0000
Message-ID: <557544.c5623092289@nixpkgs.nixlore.dev>
In-Reply-To: <557544@nixpkgs.nixlore.dev>
References: <557544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557544#issuecomment-5623092289
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
 > CMake Error at /nix/store/c2phnwl576h8g6vpb3l7h3gm82pipcml-libhwy-1.4.0-dev/lib/cmake/hwy/hwy-config.cmake:103 …
┃        >   The imported target "hwy::hwy" references the file
┃        >
┃        >      "/nix/store/c2phnwl576h8g6vpb3l7h3gm82pipcml-libhwy-1.4.0-dev/lib/libhwy.so.1.4.0"
┃        >
┃        >   but this file does not exist.  Possible reasons include:
┃        >
┃        >   * The file was deleted, renamed, or moved to another location.
┃        >
┃        >   * An install or uninstall procedure did not complete successfully.
┃        >
┃        >   * The installation package was faulty and contained
┃        >
┃        >      "/nix/store/c2phnwl576h8g6vpb3l7h3gm82pipcml-libhwy-1.4.0-dev/lib/cmake/hwy/hwy-config.cmake"
┃        >
┃        >   but not all the files it references.
```
