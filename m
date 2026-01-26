From: "xanth" <xanth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: swift on darwin
Date: Mon, 26 Jan 2026 04:29:22 +0000
Message-ID: <483584.c3797855097@nixpkgs.nixlore.dev>
In-Reply-To: <483584@nixpkgs.nixlore.dev>
References: <483584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483584#issuecomment-3797855097
X-GitHub-Login: xanth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seeing the same issue here

```log
$ sudo darwin-rebuild switch --flake .
building the system configuration...
warning: Git tree '/Users/xanth/.config/nix' is dirty
evaluation warning: nixfmt-rfc-style is now the same as pkgs.nixfmt which should be used instead.
these 33 derivations will be built:
  /nix/store/lghszxcp38ydvdlmcmkk7w1fsszyp7cp-swift-5.10.1.drv
  /nix/store/ab6rm20gad0jbqp6wmx42f172f76nmx2-clang-wrapper-21.1.8.drv
  /nix/store/h9snh2pc6fx0rh33dh5z1rfj7mhfcp0q-swift-wrapper-5.10.1.drv
  /nix/store/3axxf6n03zx25hx33vxh3g46hrgx9l9z-swift-system.drv
  /nix/store/c2skv9nkfmhiajd3kxx8k94klgm9yzmd-swift-corelibs-xctest-5.10.1.drv
  /nix/store/ajq7vc5pryngd7lhgnfxx7h8hfyphxka-swift-asn1.drv
  /nix/store/chr6lz20zxzmp9xpbimp868fhc9habky-swift-tools-support-core.drv
  /nix/store/fpk79y5gf2h0s2sgwlaf9k84c16bd7x3-swift-crypto.drv
  /nix/store/nchfsxvy563h97jip25sk24csbmqv384-swift-argument-parser.drv
  /nix/store/6qmwgfbj2bq70pa7w53zvl3fv5836qqp-Yams.drv
  /nix/store/zpx1wh26597dr5m7602jdg798ci63w3z-llbuild.drv
  /nix/store/szyamf8z6a3db045vjddyax7bf2qlx80-swift-driver.drv
  /nix/store/yx3v1vjplwi5gkd6nsapqa1ma35nxhx3-swift-collections.drv
  /nix/store/z7ypjxnkzw11k8lgxsqkfh2b2hg12j7g-swift-certificates.drv
  /nix/store/zk982llvpzgdg4qxwcl7b5lrd2qghdnd-fix-stdlib-path.patch.drv
  /nix/store/y4avx96ldqn1f23az7k82aamgpqybdip-swiftpm-bootstrap-5.10.1.drv
  /nix/store/kvv8c5fdmx29v6qgvyd050kqm49kfq8k-swiftpm-5.10.1.drv
  /nix/store/dnnv2xay2kpmmq189cjnmm0jwbv8mfmn-swift-driver-5.10.1.drv
  /nix/store/90gi7sjbxghqcbzjwp4if8rnwkp7h959-swift-wrapper-5.10.1.drv
  /nix/store/qld4xwjhcrn9b9zz4pnq8dxlb9fzbaf3-dotnet-stage0-vmr-8.0.23.drv
  /nix/store/8h3zxgr7kqg16yjzc3384lqlpkrsxsb2-dotnet-stage0-sdk-8.0.123.drv
  /nix/store/wz16r6z2435qarwxmhzv497kih32vjzg-dotnet-vmr-8.0.23.drv
  /nix/store/3xxls063c019d77rijnrp0ymrdcjz841-dotnet-aspnetcore-runtime-8.0.23.drv
  /nix/store/7qnd5shqbxrcmkz4hwjwzf2z9yglmzd9-dotnet-runtime-8.0.23.drv
  /nix/store/bnnwqk69rz03m2zrc57hn905j81ndg82-dotnet-runtime-wrapped-8.0.23.drv
  /nix/store/ppryq5sr2z175hv95fy2znqjb0p2adbf-dotnet-aspnetcore-runtime-wrapped-8.0.23.drv
  /nix/store/f4zrvdh3vdgnmwa8ypnaz4fwmdpdh15i-dotnet-sdk-8.0.417.drv
  /nix/store/jq31db9iyfcg6nvr66rm1mrc76xmfmlv-dotnet-sdk-wrapped-8.0.417.drv
  /nix/store/w0nb2ixrrzq6vp0ilkk04c3zidrc3n18-pre-commit-4.5.1.drv
  /nix/store/i0512d0303vvdkdr0jdglip2gq1s7ypj-system-applications.drv
  /nix/store/xclhbzsq4gxjmgbfs4fzsjpiq1gcshyr-system-path.drv
  /nix/store/w9cvfs3fxsljnczpsa42ba56hwj93shm-etc.drv
  /nix/store/v521cvbwiaxa72mv12rb4xiqi4c53l44-darwin-system-26.05.0fc4e7a.drv
these 2 paths will be fetched (133.37 MiB download, 637.35 MiB unpacked):
  /nix/store/c305hbrc735iivdkz5dzwzsg0dk3syyk-dotnet-sdk-10.0.102
  /nix/store/xq393hiqysd2xgjadi4mm1w0cphqhpic-dotnet-sdk-wrapped-10.0.102
copying path '/nix/store/c305hbrc735iivdkz5dzwzsg0dk3syyk-dotnet-sdk-10.0.102' from 'https://cache.nixos.org'...
building '/nix/store/lghszxcp38ydvdlmcmkk7w1fsszyp7cp-swift-5.10.1.drv'...
copying path '/nix/store/xq393hiqysd2xgjadi4mm1w0cphqhpic-dotnet-sdk-wrapped-10.0.102' from 'https://cache.nixos.org'...
error: Cannot build '/nix/store/lghszxcp38ydvdlmcmkk7w1fsszyp7cp-swift-5.10.1.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/4xhl8sgydl4xmj9v1h4qknh011vbs5xr-swift-5.10.1-doc
         /nix/store/c97ysqzz9w49422qiq7jgbzk2zq38vg7-swift-5.10.1-man
         /nix/store/cz7q9k1h4mc94dnihm7dj5668zfjxk34-swift-5.10.1-lib
         /nix/store/h8jlj4jnxb2jisj0a895fr8171qgysws-swift-5.10.1
         /nix/store/jg5pi99pq36m55i8yvdhvhrgy7zmnccd-swift-5.10.1-dev
       Last 25 log lines:
       > In file included from /nix/var/nix/builds/nix-45555-2232101442/src/swift/include/swift/SIL/SILFunction.h:26:
       > In file included from /nix/var/nix/builds/nix-45555-2232101442/src/swift/include/swift/SIL/SILBasicBlock.h:24:
       > /nix/var/nix/builds/nix-45555-2232101442/src/swift/include/swift/SIL/SILInstruction.h:1149:17: warning: 'offsetof' on non-standard-layout type 'SingleValueInstruction' [-Winvalid-offsetof]
       >  1149 |   static_assert(offsetof(SingleValueInstruction, kind) ==
       >       |                 ^                                ~~~~
       > /nix/store/rzggksbv3l3rp8appk6dw71b0wn4ar18-clang-wrapper-21.1.8/resource-root/include/__stddef_offsetof.h:16:24: note: expanded from macro 'offsetof'
       >    16 | #define offsetof(t, d) __builtin_offsetof(t, d)
       >       |                        ^                     ~
       > In file included from /nix/var/nix/builds/nix-45555-2232101442/src/swift/tools/SourceKit/lib/SwiftLang/SwiftEditor.cpp:15:
       > In file included from /nix/var/nix/builds/nix-45555-2232101442/src/swift/tools/SourceKit/lib/SwiftLang/SwiftLangSupport.h:30:
       > In file included from /nix/var/nix/builds/nix-45555-2232101442/src/swift/include/swift/IDETool/CompileInstance.h:16:
       > In file included from /nix/var/nix/builds/nix-45555-2232101442/src/swift/include/swift/Frontend/Frontend.h:43:
       > In file included from /nix/var/nix/builds/nix-45555-2232101442/src/swift/include/swift/Subsystems.h:20:
       > In file included from /nix/var/nix/builds/nix-45555-2232101442/src/swift/include/swift/AST/TBDGenRequests.h:24:
       > In file included from /nix/var/nix/builds/nix-45555-2232101442/src/swift/include/swift/IRGen/Linking.h:23:
       > In file included from /nix/var/nix/builds/nix-45555-2232101442/src/swift/include/swift/SIL/SILFunction.h:26:
       > In file included from /nix/var/nix/builds/nix-45555-2232101442/src/swift/include/swift/SIL/SILBasicBlock.h:24:
       > /nix/var/nix/builds/nix-45555-2232101442/src/swift/include/swift/SIL/SILInstruction.h:1150:17: warning: 'offsetof' on non-standard-layout type 'NonSingleValueInstruction' [-Winvalid-offsetof]
       >  1150 |                 offsetof(NonSingleValueInstruction, kind),
       >       |                 ^                                   ~~~~
       > /nix/store/rzggksbv3l3rp8appk6dw71b0wn4ar18-clang-wrapper-21.1.8/resource-root/include/__stddef_offsetof.h:16:24: note: expanded from macro 'offsetof'
       >    16 | #define offsetof(t, d) __builtin_offsetof(t, d)
       >       |                        ^                     ~
       > 7 warnings generated.
       > ninja: build stopped: subcommand failed.
       For full logs, run:
         nix log /nix/store/lghszxcp38ydvdlmcmkk7w1fsszyp7cp-swift-5.10.1.drv
error: Cannot build '/nix/store/lghszxcp38ydvdlmcmkk7w1fsszyp7cp-swift-5.10.1.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/4xhl8sgydl4xmj9v1h4qknh011vbs5xr-swift-5.10.1-doc
         /nix/store/c97ysqzz9w49422qiq7jgbzk2zq38vg7-swift-5.10.1-man
         /nix/store/cz7q9k1h4mc94dnihm7dj5668zfjxk34-swift-5.10.1-lib
         /nix/store/h8jlj4jnxb2jisj0a895fr8171qgysws-swift-5.10.1
         /nix/store/jg5pi99pq36m55i8yvdhvhrgy7zmnccd-swift-5.10.1-dev
       Last 25 log lines:
       > In file included from /nix/var/nix/builds/nix-45555-2232101442/src/swift/include/swift/SIL/SILFunction.h:26:
       > In file included from /nix/var/nix/builds/nix-45555-2232101442/src/swift/include/swift/SIL/SILBasicBlock.h:24:
       > /nix/var/nix/builds/nix-45555-2232101442/src/swift/include/swift/SIL/SILInstruction.h:1149:17: warning: 'offsetof' on non-standard-layout type 'SingleValueInstruction' [-Winvalid-offsetof]
       >  1149 |   static_assert(offsetof(SingleValueInstruction, kind) ==
       >       |                 ^                                ~~~~
       > /nix/store/rzggksbv3l3rp8appk6dw71b0wn4ar18-clang-wrapper-21.1.8/resource-root/include/__stddef_offsetof.h:16:24: note: expanded from macro 'offsetof'
       >    16 | #define offsetof(t, d) __builtin_offsetof(t, d)
       >       |                        ^                     ~
       > In file included from /nix/var/nix/builds/nix-45555-2232101442/src/swift/tools/SourceKit/lib/SwiftLang/SwiftEditor.cpp:15:
       > In file included from /nix/var/nix/builds/nix-45555-2232101442/src/swift/tools/SourceKit/lib/SwiftLang/SwiftLangSupport.h:30:
       > In file included from /nix/var/nix/builds/nix-45555-2232101442/src/swift/include/swift/IDETool/CompileInstance.h:16:
       > In file included from /nix/var/nix/builds/nix-45555-2232101442/src/swift/include/swift/Frontend/Frontend.h:43:
       > In file included from /nix/var/nix/builds/nix-45555-2232101442/src/swift/include/swift/Subsystems.h:20:
       > In file included from /nix/var/nix/builds/nix-45555-2232101442/src/swift/include/swift/AST/TBDGenRequests.h:24:
       > In file included from /nix/var/nix/builds/nix-45555-2232101442/src/swift/include/swift/IRGen/Linking.h:23:
       > In file included from /nix/var/nix/builds/nix-45555-2232101442/src/swift/include/swift/SIL/SILFunction.h:26:
       > In file included from /nix/var/nix/builds/nix-45555-2232101442/src/swift/include/swift/SIL/SILBasicBlock.h:24:
       > /nix/var/nix/builds/nix-45555-2232101442/src/swift/include/swift/SIL/SILInstruction.h:1150:17: warning: 'offsetof' on non-standard-layout type 'NonSingleValueInstruction' [-Winvalid-offsetof]
       >  1150 |                 offsetof(NonSingleValueInstruction, kind),
       >       |                 ^                                   ~~~~
       > /nix/store/rzggksbv3l3rp8appk6dw71b0wn4ar18-clang-wrapper-21.1.8/resource-root/include/__stddef_offsetof.h:16:24: note: expanded from macro 'offsetof'
       >    16 | #define offsetof(t, d) __builtin_offsetof(t, d)
       >       |                        ^                     ~
       > 7 warnings generated.
       > ninja: build stopped: subcommand failed.
       For full logs, run:
         nix log /nix/store/lghszxcp38ydvdlmcmkk7w1fsszyp7cp-swift-5.10.1.drv
error: Cannot build '/nix/store/lghszxcp38ydvdlmcmkk7w1fsszyp7cp-swift-5.10.1.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/4xhl8sgydl4xmj9v1h4qknh011vbs5xr-swift-5.10.1-doc
         /nix/store/c97ysqzz9w49422qiq7jgbzk2zq38vg7-swift-5.10.1-man
         /nix/store/cz7q9k1h4mc94dnihm7dj5668zfjxk34-swift-5.10.1-lib
         /nix/store/h8jlj4jnxb2jisj0a895fr8171qgysws-swift-5.10.1
         /nix/store/jg5pi99pq36m55i8yvdhvhrgy7zmnccd-swift-5.10.1-dev
       Last 25 log lines:
       > In file included from /nix/var/nix/builds/nix-45555-2232101442/src/swift/include/swift/SIL/SILFunction.h:26:
       > In file included from /nix/var/nix/builds/nix-45555-2232101442/src/swift/include/swift/SIL/SILBasicBlock.h:24:
       > /nix/var/nix/builds/nix-45555-2232101442/src/swift/include/swift/SIL/SILInstruction.h:1149:17: warning: 'offsetof' on non-standard-layout type 'SingleValueInstruction' [-Winvalid-offsetof]
       >  1149 |   static_assert(offsetof(SingleValueInstruction, kind) ==
       >       |                 ^                                ~~~~
       > /nix/store/rzggksbv3l3rp8appk6dw71b0wn4ar18-clang-wrapper-21.1.8/resource-root/include/__stddef_offsetof.h:16:24: note: expanded from macro 'offsetof'
       >    16 | #define offsetof(t, d) __builtin_offsetof(t, d)
       >       |                        ^                     ~
       > In file included from /nix/var/nix/builds/nix-45555-2232101442/src/swift/tools/SourceKit/lib/SwiftLang/SwiftEditor.cpp:15:
       > In file included from /nix/var/nix/builds/nix-45555-2232101442/src/swift/tools/SourceKit/lib/SwiftLang/SwiftLangSupport.h:30:
       > In file included from /nix/var/nix/builds/nix-45555-2232101442/src/swift/include/swift/IDETool/CompileInstance.h:16:
       > In file included from /nix/var/nix/builds/nix-45555-2232101442/src/swift/include/swift/Frontend/Frontend.h:43:
       > In file included from /nix/var/nix/builds/nix-45555-2232101442/src/swift/include/swift/Subsystems.h:20:
       > In file included from /nix/var/nix/builds/nix-45555-2232101442/src/swift/include/swift/AST/TBDGenRequests.h:24:
       > In file included from /nix/var/nix/builds/nix-45555-2232101442/src/swift/include/swift/IRGen/Linking.h:23:
       > In file included from /nix/var/nix/builds/nix-45555-2232101442/src/swift/include/swift/SIL/SILFunction.h:26:
       > In file included from /nix/var/nix/builds/nix-45555-2232101442/src/swift/include/swift/SIL/SILBasicBlock.h:24:
       > /nix/var/nix/builds/nix-45555-2232101442/src/swift/include/swift/SIL/SILInstruction.h:1150:17: warning: 'offsetof' on non-standard-layout type 'NonSingleValueInstruction' [-Winvalid-offsetof]
       >  1150 |                 offsetof(NonSingleValueInstruction, kind),
       >       |                 ^                                   ~~~~
       > /nix/store/rzggksbv3l3rp8appk6dw71b0wn4ar18-clang-wrapper-21.1.8/resource-root/include/__stddef_offsetof.h:16:24: note: expanded from macro 'offsetof'
       >    16 | #define offsetof(t, d) __builtin_offsetof(t, d)
       >       |                        ^                     ~
       > 7 warnings generated.
       > ninja: build stopped: subcommand failed.
       For full logs, run:
         nix log /nix/store/lghszxcp38ydvdlmcmkk7w1fsszyp7cp-swift-5.10.1.drv
error: Cannot build '/nix/store/90gi7sjbxghqcbzjwp4if8rnwkp7h959-swift-wrapper-5.10.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/4vjp1fc62brcf9nrsl921x361ngxm9n5-swift-wrapper-5.10.1-man
         /nix/store/7nszilqipi279da6cbm7ap10x42wrhph-swift-wrapper-5.10.1
error: Cannot build '/nix/store/wz16r6z2435qarwxmhzv497kih32vjzg-dotnet-vmr-8.0.23.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/b57q56yvk67bibqpb0bn66zdrl2q7d46-dotnet-vmr-8.0.23-man
         /nix/store/f065j8c7z3cr6cm5wqlx6al5jrq31jvj-dotnet-vmr-8.0.23
error: Cannot build '/nix/store/3xxls063c019d77rijnrp0ymrdcjz841-dotnet-aspnetcore-runtime-8.0.23.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/0akm2rn1sm9zfadjnnahpsc08hgns58y-dotnet-aspnetcore-runtime-8.0.23
         /nix/store/5h3fkwsgicsdwij2fvr66fxcmlmcm70m-dotnet-aspnetcore-runtime-8.0.23-man
error: Cannot build '/nix/store/7qnd5shqbxrcmkz4hwjwzf2z9yglmzd9-dotnet-runtime-8.0.23.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/4fkziab0jmbwplzs6nwgwkqz9fpcc1ma-dotnet-runtime-8.0.23
         /nix/store/m8hfjfjak5zr4g6a1h9sxwvsbf87w2kv-dotnet-runtime-8.0.23-man
error: Cannot build '/nix/store/ppryq5sr2z175hv95fy2znqjb0p2adbf-dotnet-aspnetcore-runtime-wrapped-8.0.23.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/xckg1csas8zs87bldbd76wb1q25ldg4g-dotnet-aspnetcore-runtime-wrapped-8.0.23
         /nix/store/y54ws98k9hxj9cyxjm4hlmvv25zw85jb-dotnet-aspnetcore-runtime-wrapped-8.0.23-man
error: Cannot build '/nix/store/f4zrvdh3vdgnmwa8ypnaz4fwmdpdh15i-dotnet-sdk-8.0.417.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/7gc3jzxz7pa64z8ajai4mbxqgl4ndl9f-dotnet-sdk-8.0.417
error: Cannot build '/nix/store/jq31db9iyfcg6nvr66rm1mrc76xmfmlv-dotnet-sdk-wrapped-8.0.417.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/lsh83zvqzlg781hy0sh53aanq5whl6vb-dotnet-sdk-wrapped-8.0.417
error: Cannot build '/nix/store/w0nb2ixrrzq6vp0ilkk04c3zidrc3n18-pre-commit-4.5.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/416b43a1x26kmr5vgvhln3nccjnbycjf-pre-commit-4.5.1-dist
         /nix/store/qrcnnadhg06kdiimqlb4naf25gyngbhr-pre-commit-4.5.1
error: Cannot build '/nix/store/i0512d0303vvdkdr0jdglip2gq1s7ypj-system-applications.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/afxprl5p9a870h28fk2pfc6ndm9zs8n7-system-applications
error: Cannot build '/nix/store/xclhbzsq4gxjmgbfs4fzsjpiq1gcshyr-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/7h7590ca92q48kam380zki7bgh6wq4pi-system-path
error: Cannot build '/nix/store/v521cvbwiaxa72mv12rb4xiqi4c53l44-darwin-system-26.05.0fc4e7a.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/0sy8rcbyv4r394q5a1ks7rkqz2v635v1-darwin-system-26.05.0fc4e7a
```
