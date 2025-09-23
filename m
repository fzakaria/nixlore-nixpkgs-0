From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxkit: 1.7.1 -> 1.8.1
Date: Tue, 23 Sep 2025 14:02:31 +0000
Message-ID: <439799.c3324159590@nixpkgs.nixlore.dev>
In-Reply-To: <439799@nixpkgs.nixlore.dev>
References: <439799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439799#issuecomment-3324159590
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 439799`
Commit: `8befc6a5a806e9105da48003af6682a9e60964d6`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- linuxkit

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- linuxkit

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- linuxkit

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- linuxkit

---

Error logs: `x86_64-darwin`

linuxkit
<pre>In file included from ./virtualization_12_3.h:9:
./virtualization_helper.h:39:9: warning: macOS 13 API has been disabled [-W#pragma-messages]
# github.com/Code-Hex/vz/v3
In file included from virtualization_13.m:7:
In file included from ./virtualization_13.h:9:
./virtualization_helper.h:39:9: warning: macOS 13 API has been disabled [-W#pragma-messages]
# github.com/Code-Hex/vz/v3
In file included from virtualization_debug.m:8:
./virtualization_helper.h:39:9: warning: macOS 13 API has been disabled [-W#pragma-messages]
# github.com/Code-Hex/vz/v3
In file included from virtualization_helper.m:7:
./virtualization_helper.h:39:9: warning: macOS 13 API has been disabled [-W#pragma-messages]
# github.com/linuxkit/linuxkit/src/cmd/linuxkit
/nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/pkg/tool/darwin_amd64/link: running clang failed: exit status 1
/nix/store/fk99cziyah7im2bahq2gw71cj90hwcq6-clang-wrapper-19.1.7/bin/clang -arch x86_64 -m64 -Wl,-S -Wl,-x -o $WORK/b001/exe/a.out -Qunused-arguments /private/tmp/nix-build-linuxkit-1.8.1.drv-1/go-link-3005519097/go.o /private/tmp/nix-build-linuxkit-1.8.1.drv-1/go-link-3005519097/000000.o /private/tmp/nix-build-linuxkit-1.8.1.drv-1/go-link-3005519097/000001.o /private/tmp/nix-build-linuxkit-1.8.1.drv-1/go-link-3005519097/000002.o /private/tmp/nix-build-linuxkit-1.8.1.drv-1/go-link-3005519097/000003.o /private/tmp/nix-build-linuxkit-1.8.1.drv-1/go-link-3005519097/000004.o /private/tmp/nix-build-linuxkit-1.8.1.drv-1/go-link-3005519097/000005.o /private/tmp/nix-build-linuxkit-1.8.1.drv-1/go-link-3005519097/000006.o /private/tmp/nix-build-linuxkit-1.8.1.drv-1/go-link-3005519097/000007.o /private/tmp/nix-build-linuxkit-1.8.1.drv-1/go-link-3005519097/000008.o /private/tmp/nix-build-linuxkit-1.8.1.drv-1/go-link-3005519097/000009.o /private/tmp/nix-build-linuxkit-1.8.1.drv-1/go-link-3005519097/000010.o /private/tmp/nix-build-linuxkit-1.8.1.drv-1/go-link-3005519097/000011.o /private/tmp/nix-build-linuxkit-1.8.1.drv-1/go-link-3005519097/000012.o /private/tmp/nix-build-linuxkit-1.8.1.drv-1/go-link-3005519097/000013.o /private/tmp/nix-build-linuxkit-1.8.1.drv-1/go-link-3005519097/000014.o /private/tmp/nix-build-linuxkit-1.8.1.drv-1/go-link-3005519097/000015.o /private/tmp/nix-build-linuxkit-1.8.1.drv-1/go-link-3005519097/000016.o /private/tmp/nix-build-linuxkit-1.8.1.drv-1/go-link-3005519097/000017.o /private/tmp/nix-build-linuxkit-1.8.1.drv-1/go-link-3005519097/000018.o /private/tmp/nix-build-linuxkit-1.8.1.drv-1/go-link-3005519097/000019.o /private/tmp/nix-build-linuxkit-1.8.1.drv-1/go-link-3005519097/000020.o /private/tmp/nix-build-linuxkit-1.8.1.drv-1/go-link-3005519097/000021.o /private/tmp/nix-build-linuxkit-1.8.1.drv-1/go-link-3005519097/000022.o /private/tmp/nix-build-linuxkit-1.8.1.drv-1/go-link-3005519097/000023.o /private/tmp/nix-build-linuxkit-1.8.1.drv-1/go-link-3005519097/000024.o /private/tmp/nix-build-linuxkit-1.8.1.drv-1/go-link-3005519097/000025.o /private/tmp/nix-build-linuxkit-1.8.1.drv-1/go-link-3005519097/000026.o /private/tmp/nix-build-linuxkit-1.8.1.drv-1/go-link-3005519097/000027.o /private/tmp/nix-build-linuxkit-1.8.1.drv-1/go-link-3005519097/000028.o /private/tmp/nix-build-linuxkit-1.8.1.drv-1/go-link-3005519097/000029.o /private/tmp/nix-build-linuxkit-1.8.1.drv-1/go-link-3005519097/000030.o /private/tmp/nix-build-linuxkit-1.8.1.drv-1/go-link-3005519097/000031.o /private/tmp/nix-build-linuxkit-1.8.1.drv-1/go-link-3005519097/000032.o /private/tmp/nix-build-linuxkit-1.8.1.drv-1/go-link-3005519097/000033.o /private/tmp/nix-build-linuxkit-1.8.1.drv-1/go-link-3005519097/000034.o /private/tmp/nix-build-linuxkit-1.8.1.drv-1/go-link-3005519097/000035.o /private/tmp/nix-build-linuxkit-1.8.1.drv-1/go-link-3005519097/000036.o /private/tmp/nix-build-linuxkit-1.8.1.drv-1/go-link-3005519097/000037.o /private/tmp/nix-build-linuxkit-1.8.1.drv-1/go-link-3005519097/000038.o -O2 -g -lobjc -framework Foundation -framework Virtualization -lobjc -framework Foundation -framework Virtualization -lobjc -framework Foundation -lobjc -framework Foundation -framework Virtualization -lobjc -framework Foundation -framework Virtualization -lobjc -framework Foundation -framework Virtualization -lobjc -framework Foundation -framework Virtualization -lobjc -framework Foundation -framework Virtualization -lobjc -framework Foundation -framework Virtualization -lobjc -framework Foundation -framework Virtualization -lobjc -framework Foundation -framework Virtualization -lobjc -framework Foundation -lobjc -framework Foundation -framework Virtualization -lobjc -framework Foundation -framework Virtualization -lobjc -framework Foundation -framework Virtualization -lobjc -framework Foundation -framework Virtualization -lobjc -framework Foundation -framework Virtualization -lobjc -framework Foundation -framework Virtualization -lobjc -framework Foundation -framework Virtualization -framework Cocoa -lobjc -lresolv -O2 -g -lpthread -O2 -g -lobjc -framework Foundation -framework CoreFoundation -framework Security
Undefined symbols for architecture x86_64:
  &quot;_OBJC_CLASS_$_AppDelegate&quot;, referenced from:
      objc-class-ref in 000021.o
ld: symbol(s) not found for architecture x86_64
clang: error: linker command failed with exit code 1 (use -v to see invocation)</pre>

---

Error logs: `aarch64-darwin`

linuxkit
<pre>In file included from ./virtualization_13.h:9:
./virtualization_helper.h:39:9: warning: macOS 13 API has been disabled [-W#pragma-messages]
# github.com/Code-Hex/vz/v3
In file included from virtualization_13_arm64.m:7:
In file included from ./virtualization_13_arm64.h:15:
./virtualization_helper.h:39:9: warning: macOS 13 API has been disabled [-W#pragma-messages]
# github.com/Code-Hex/vz/v3
In file included from virtualization_debug.m:8:
./virtualization_helper.h:39:9: warning: macOS 13 API has been disabled [-W#pragma-messages]
# github.com/Code-Hex/vz/v3
In file included from virtualization_helper.m:7:
./virtualization_helper.h:39:9: warning: macOS 13 API has been disabled [-W#pragma-messages]
# github.com/linuxkit/linuxkit/src/cmd/linuxkit
/nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/pkg/tool/darwin_arm64/link: running clang failed: exit status 1
/nix/store/zzx6cfl99zknfrj9v7lmrshwzslfjv26-clang-wrapper-19.1.7/bin/clang -arch arm64 -Wl,-S -Wl,-x -o $WORK/b001/exe/a.out -Qunused-arguments /private/tmp/nix-build-linuxkit-1.8.1.drv-0/go-link-645831227/go.o /private/tmp/nix-build-linuxkit-1.8.1.drv-0/go-link-645831227/000000.o /private/tmp/nix-build-linuxkit-1.8.1.drv-0/go-link-645831227/000001.o /private/tmp/nix-build-linuxkit-1.8.1.drv-0/go-link-645831227/000002.o /private/tmp/nix-build-linuxkit-1.8.1.drv-0/go-link-645831227/000003.o /private/tmp/nix-build-linuxkit-1.8.1.drv-0/go-link-645831227/000004.o /private/tmp/nix-build-linuxkit-1.8.1.drv-0/go-link-645831227/000005.o /private/tmp/nix-build-linuxkit-1.8.1.drv-0/go-link-645831227/000006.o /private/tmp/nix-build-linuxkit-1.8.1.drv-0/go-link-645831227/000007.o /private/tmp/nix-build-linuxkit-1.8.1.drv-0/go-link-645831227/000008.o /private/tmp/nix-build-linuxkit-1.8.1.drv-0/go-link-645831227/000009.o /private/tmp/nix-build-linuxkit-1.8.1.drv-0/go-link-645831227/000010.o /private/tmp/nix-build-linuxkit-1.8.1.drv-0/go-link-645831227/000011.o /private/tmp/nix-build-linuxkit-1.8.1.drv-0/go-link-645831227/000012.o /private/tmp/nix-build-linuxkit-1.8.1.drv-0/go-link-645831227/000013.o /private/tmp/nix-build-linuxkit-1.8.1.drv-0/go-link-645831227/000014.o /private/tmp/nix-build-linuxkit-1.8.1.drv-0/go-link-645831227/000015.o /private/tmp/nix-build-linuxkit-1.8.1.drv-0/go-link-645831227/000016.o /private/tmp/nix-build-linuxkit-1.8.1.drv-0/go-link-645831227/000017.o /private/tmp/nix-build-linuxkit-1.8.1.drv-0/go-link-645831227/000018.o /private/tmp/nix-build-linuxkit-1.8.1.drv-0/go-link-645831227/000019.o /private/tmp/nix-build-linuxkit-1.8.1.drv-0/go-link-645831227/000020.o /private/tmp/nix-build-linuxkit-1.8.1.drv-0/go-link-645831227/000021.o /private/tmp/nix-build-linuxkit-1.8.1.drv-0/go-link-645831227/000022.o /private/tmp/nix-build-linuxkit-1.8.1.drv-0/go-link-645831227/000023.o /private/tmp/nix-build-linuxkit-1.8.1.drv-0/go-link-645831227/000024.o /private/tmp/nix-build-linuxkit-1.8.1.drv-0/go-link-645831227/000025.o /private/tmp/nix-build-linuxkit-1.8.1.drv-0/go-link-645831227/000026.o /private/tmp/nix-build-linuxkit-1.8.1.drv-0/go-link-645831227/000027.o /private/tmp/nix-build-linuxkit-1.8.1.drv-0/go-link-645831227/000028.o /private/tmp/nix-build-linuxkit-1.8.1.drv-0/go-link-645831227/000029.o /private/tmp/nix-build-linuxkit-1.8.1.drv-0/go-link-645831227/000030.o /private/tmp/nix-build-linuxkit-1.8.1.drv-0/go-link-645831227/000031.o /private/tmp/nix-build-linuxkit-1.8.1.drv-0/go-link-645831227/000032.o /private/tmp/nix-build-linuxkit-1.8.1.drv-0/go-link-645831227/000033.o /private/tmp/nix-build-linuxkit-1.8.1.drv-0/go-link-645831227/000034.o /private/tmp/nix-build-linuxkit-1.8.1.drv-0/go-link-645831227/000035.o /private/tmp/nix-build-linuxkit-1.8.1.drv-0/go-link-645831227/000036.o /private/tmp/nix-build-linuxkit-1.8.1.drv-0/go-link-645831227/000037.o /private/tmp/nix-build-linuxkit-1.8.1.drv-0/go-link-645831227/000038.o /private/tmp/nix-build-linuxkit-1.8.1.drv-0/go-link-645831227/000039.o /private/tmp/nix-build-linuxkit-1.8.1.drv-0/go-link-645831227/000040.o /private/tmp/nix-build-linuxkit-1.8.1.drv-0/go-link-645831227/000041.o /private/tmp/nix-build-linuxkit-1.8.1.drv-0/go-link-645831227/000042.o /private/tmp/nix-build-linuxkit-1.8.1.drv-0/go-link-645831227/000043.o /private/tmp/nix-build-linuxkit-1.8.1.drv-0/go-link-645831227/000044.o /private/tmp/nix-build-linuxkit-1.8.1.drv-0/go-link-645831227/000045.o /private/tmp/nix-build-linuxkit-1.8.1.drv-0/go-link-645831227/000046.o -O2 -g -lobjc -framework Foundation -framework Virtualization -lobjc -framework Foundation -framework Virtualization -lobjc -framework Foundation -framework Virtualization -lobjc -framework Foundation -lobjc -framework Foundation -framework Virtualization -lobjc -framework Foundation -framework Virtualization -lobjc -framework Foundation -framework Virtualization -lobjc -framework Foundation -framework Virtualization -lobjc -framework Foundation -framework Virtualization -lobjc -framework Foundation -framework Virtualization -lobjc -framework Foundation -framework Virtualization -lobjc -framework Foundation -framework Virtualization -lobjc -framework Foundation -framework Virtualization -lobjc -framework Foundation -lobjc -framework Foundation -framework Virtualization -lobjc -framework Foundation -framework Virtualization -lobjc -framework Foundation -framework Virtualization -lobjc -framework Foundation -framework Virtualization -lobjc -framework Foundation -framework Virtualization -lobjc -framework Foundation -framework Virtualization -lobjc -framework Foundation -framework Virtualization -lobjc -framework Foundation -framework Virtualization -lobjc -framework Foundation -framework Virtualization -lobjc -framework Foundation -framework Virtualization -framework Cocoa -lobjc -framework Foundation -framework Virtualization -lobjc -lresolv -O2 -g -framework CoreFoundation -O2 -g -lobjc -framework Foundation -framework CoreFoundation -framework Security
Undefined symbols for architecture arm64:
  &quot;_OBJC_CLASS_$_AppDelegate&quot;, referenced from:
      objc-class-ref in 000027.o
ld: symbol(s) not found for architecture arm64
clang: error: linker command failed with exit code 1 (use -v to see invocation)</pre>
