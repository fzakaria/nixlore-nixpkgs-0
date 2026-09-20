From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aerion: disable automatic updates for aerion-creds
Date: Sun, 20 Sep 2026 15:03:23 +0000
Message-ID: <564573.c5750602032@nixpkgs.nixlore.dev>
In-Reply-To: <564573@nixpkgs.nixlore.dev>
References: <564573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564573#issuecomment-5750602032
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 564573`
Commit: `a236e845e43da32825a094bf577f6e58ddeb788c`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- aerion

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- aerion
- aerion-creds

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- aerion

---

aerion
<pre>@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/f5lnzvkiy8crwpgjlh2hi71dhicqx2jq-source
source root is source
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
Running phase: buildPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
Building subPackage .
# github.com/hkdb/aerion
/nix/store/ynhaddwnkhvlr6qn7scbrj1515k52gnw-go-1.26.7/share/go/pkg/tool/darwin_arm64/link: running clang failed: exit status 1
/nix/store/2yfrcmkvspsrjhj283gdawqp37aghxva-clang-wrapper-21.1.8/bin/clang -arch arm64 -Wl,-headerpad,1144 -o $WORK/b001/exe/a.out -Qunused-arguments /nix/var/nix/builds/nix-50915-1165717102/go-link-1774322667/go.o /nix/var/nix/builds/nix-50915-1165717102/go-link-1774322667/000000.o /nix/var/nix/builds/nix-50915-1165717102/go-link-1774322667/000001.o /nix/var/nix/builds/nix-50915-1165717102/go-link-1774322667/000002.o /nix/var/nix/builds/nix-50915-1165717102/go-link-1774322667/000003.o /nix/var/nix/builds/nix-50915-1165717102/go-link-1774322667/000004.o /nix/var/nix/builds/nix-50915-1165717102/go-link-1774322667/000005.o /nix/var/nix/builds/nix-50915-1165717102/go-link-1774322667/000006.o /nix/var/nix/builds/nix-50915-1165717102/go-link-1774322667/000007.o /nix/var/nix/builds/nix-50915-1165717102/go-link-1774322667/000008.o /nix/var/nix/builds/nix-50915-1165717102/go-link-1774322667/000009.o /nix/var/nix/builds/nix-50915-1165717102/go-link-1774322667/000010.o /nix/var/nix/builds/nix-50915-1165717102/go-link-1774322667/000011.o /nix/var/nix/builds/nix-50915-1165717102/go-link-1774322667/000012.o /nix/var/nix/builds/nix-50915-1165717102/go-link-1774322667/000013.o /nix/var/nix/builds/nix-50915-1165717102/go-link-1774322667/000014.o /nix/var/nix/builds/nix-50915-1165717102/go-link-1774322667/000015.o /nix/var/nix/builds/nix-50915-1165717102/go-link-1774322667/000016.o /nix/var/nix/builds/nix-50915-1165717102/go-link-1774322667/000017.o /nix/var/nix/builds/nix-50915-1165717102/go-link-1774322667/000018.o /nix/var/nix/builds/nix-50915-1165717102/go-link-1774322667/000019.o /nix/var/nix/builds/nix-50915-1165717102/go-link-1774322667/000020.o /nix/var/nix/builds/nix-50915-1165717102/go-link-1774322667/000021.o /nix/var/nix/builds/nix-50915-1165717102/go-link-1774322667/000022.o /nix/var/nix/builds/nix-50915-1165717102/go-link-1774322667/000023.o /nix/var/nix/builds/nix-50915-1165717102/go-link-1774322667/000024.o /nix/var/nix/builds/nix-50915-1165717102/go-link-1774322667/000025.o /nix/var/nix/builds/nix-50915-1165717102/go-link-1774322667/000026.o /nix/var/nix/builds/nix-50915-1165717102/go-link-1774322667/000027.o /nix/var/nix/builds/nix-50915-1165717102/go-link-1774322667/000028.o /nix/var/nix/builds/nix-50915-1165717102/go-link-1774322667/000029.o /nix/var/nix/builds/nix-50915-1165717102/go-link-1774322667/000030.o /nix/var/nix/builds/nix-50915-1165717102/go-link-1774322667/000031.o /nix/var/nix/builds/nix-50915-1165717102/go-link-1774322667/000032.o /nix/var/nix/builds/nix-50915-1165717102/go-link-1774322667/000033.o /nix/var/nix/builds/nix-50915-1165717102/go-link-1774322667/000034.o /nix/var/nix/builds/nix-50915-1165717102/go-link-1774322667/000035.o /nix/var/nix/builds/nix-50915-1165717102/go-link-1774322667/000036.o /nix/var/nix/builds/nix-50915-1165717102/go-link-1774322667/000037.o /nix/var/nix/builds/nix-50915-1165717102/go-link-1774322667/000038.o -O2 -g -framework Network -framework IOKit -framework CoreFoundation -lresolv -O2 -g -framework Foundation -framework UserNotifications -lobjc -O2 -g -framework CoreFoundation -framework CoreFoundation -framework Security -O2 -g -framework Foundation -framework Cocoa -framework WebKit -framework Foundation -framework Cocoa -framework WebKit -framework Foundation -framework Cocoa -framework WebKit -framework Foundation -framework Cocoa -framework WebKit -framework Foundation -framework Cocoa -framework WebKit -framework Foundation -framework Cocoa -framework UserNotifications -framework Foundation -framework Cocoa -framework WebKit -framework AppKit -framework Foundation -framework Cocoa -framework Foundation -framework Cocoa -framework WebKit -lobjc -O2 -g -framework Foundation -framework WebKit -framework Foundation -framework WebKit
Undefined symbols for architecture arm64:
  &quot;_OBJC_CLASS_$_UTType&quot;, referenced from:
      objc-class-ref in 000031.o
ld: symbol(s) not found for architecture arm64
clang: error: linker command failed with exit code 1 (use -v to see invocation)</pre>
