From: "RatCornu" <RatCornu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fladder: init at 0.9.0
Date: Thu, 18 Sep 2025 22:08:11 +0000
Message-ID: <432313.c3309862511@nixpkgs.nixlore.dev>
In-Reply-To: <432313@nixpkgs.nixlore.dev>
References: <432313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432313#issuecomment-3309862511
X-GitHub-Login: RatCornu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the late reply, I was busy then distracted by other projects. I fixed the review comments, but I didn't succeed in packaging fladder for linux. Help would be appreciated on this one: I keep getting the following error (even after adding `mdk-sdk`):

```
[  +60 ms] FVP_DEPS_LATEST=
[        ] Downloading mdk-sdk from https://sourceforge.net/projects/mdk-sdk/files/nightly/mdk-sdk-linux-x64.tar.xz
[        ] CMake Error at flutter/ephemeral/.plugin_symlinks/fvp/cmake/deps.cmake:46 (file):
[        ]   file DOWNLOAD cannot open file for write.
[        ] Call Stack (most recent call first):
[        ]   flutter/ephemeral/.plugin_symlinks/fvp/linux/CMakeLists.txt:57 (fvp_setup_deps)
[        ] CMake Error at flutter/ephemeral/.plugin_symlinks/fvp/cmake/deps.cmake:47 (file):
[        ]   file MD5 failed to read file
[        ]   "/build/source/linux/flutter/ephemeral/.plugin_symlinks/fvp/linux/mdk-sdk-linux-x64.tar.xz":
[        ]   No such file or directory
[        ] Call Stack (most recent call first):
[        ]   flutter/ephemeral/.plugin_symlinks/fvp/linux/CMakeLists.txt:57 (fvp_setup_deps)
[        ] MDK_SDK_MD5_SAVE:
[   +3 ms] CMake Error: Problem with archive_read_open_file(): Failed to open '/build/source/linux/flutter/ephemeral/.plugin_symlinks/fvp/linux/mdk-sdk-linux-x64.tar.xz'
[        ] CMake Error: Problem extracting tar: /build/source/linux/flutter/ephemeral/.plugin_symlinks/fvp/linux/mdk-sdk-linux-x64.tar.xz
[        ] CMake Error at flutter/ephemeral/.plugin_symlinks/fvp/cmake/deps.cmake:59 (message):
[        ]   Failed to extract mdk-sdk.  You can download manually from
[        ]   https://sourceforge.net/projects/mdk-sdk/files/nightly/mdk-sdk-linux-x64.tar.xz
[        ]   and extract to
[        ]   /build/source/linux/flutter/ephemeral/.plugin_symlinks/fvp/linux
[        ] Call Stack (most recent call first):
[        ]   flutter/ephemeral/.plugin_symlinks/fvp/linux/CMakeLists.txt:57 (fvp_setup_deps)
```
