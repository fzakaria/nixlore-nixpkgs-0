From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] swift: 5.10.1 -> 6.2.4
Date: Tue, 01 Sep 2026 23:07:26 +0000
Message-ID: <557896.c5501670110@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896#issuecomment-5501670110
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was building this series (ported to `staging-next` - though probably it didn't help with the rebuilds... anyway) for darwin and the build failed as: (`nix log /nix/store/g04ff4vws0vfhayf7ng27rqw4fkxl0hh-swiftc-6.2.4.drv`)

```
installPhase completed in 8 minutes 18 seconds
Running phase: fixupPhase
@nix {"action":"setPhase","phase":"fixupPhase"}
[...]
'../include/swift/RemoteInspection/RuntimeHeaders/llvm/Support/MemoryBuffer.h' -> '/nix/store/36kvgbcq154qsv6r8xqlg12m0pnvykg1-swiftc-6.2.4-static/include/swift/RemoteInspection/RuntimeHeaders/llvm/Support/MemoryBuffer.h'
'../include/swift/RemoteInspection/RuntimeHeaders/llvm/Support/FileOutputBuffer.h' -> '/nix/store/36kvgbcq154qsv6r8xqlg12m0pnvykg1-swiftc-6.2.4-static/include/swift/RemoteInspection/RuntimeHeaders/llvm/Support/FileOutputBuffer.h'
'../include/swift/RemoteInspection/RuntimeHeaders/llvm-c/Error.h' -> '/nix/store/36kvgbcq154qsv6r8xqlg12m0pnvykg1-swiftc-6.2.4-static/include/swift/RemoteInspection/RuntimeHeaders/llvm-c/Error.h'
'../include/swift/RemoteInspection/RuntimeHeaders/llvm-c/ExternC.h' -> '/nix/store/36kvgbcq154qsv6r8xqlg12m0pnvykg1-swiftc-6.2.4-static/include/swift/RemoteInspection/RuntimeHeaders/llvm-c/ExternC.h'
'../include/swift/RemoteInspection/RuntimeHeaders/llvm-c/Types.h' -> '/nix/store/36kvgbcq154qsv6r8xqlg12m0pnvykg1-swiftc-6.2.4-static/include/swift/RemoteInspection/RuntimeHeaders/llvm-c/Types.h'
'../include/swift/RemoteInspection/RuntimeHeaders/llvm-c/DataTypes.h' -> '/nix/store/36kvgbcq154qsv6r8xqlg12m0pnvykg1-swiftc-6.2.4-static/include/swift/RemoteInspection/RuntimeHeaders/llvm-c/DataTypes.h'
'../include/swift/Markup/SimpleFields.def' -> '/nix/store/36kvgbcq154qsv6r8xqlg12m0pnvykg1-swiftc-6.2.4-static/include/swift/Markup/SimpleFields.def'
'../include/swift/Markup/SourceLoc.h' -> '/nix/store/36kvgbcq154qsv6r8xqlg12m0pnvykg1-swiftc-6.2.4-static/include/swift/Markup/SourceLoc.h'
'../include/swift/Markup/Markup.h' -> '/nix/store/36kvgbcq154qsv6r8xqlg12m0pnvykg1-swiftc-6.2.4-static/include/swift/Markup/Markup.h'
'../include/swift/Markup/LineList.h' -> '/nix/store/36kvgbcq154qsv6r8xqlg12m0pnvykg1-swiftc-6.2.4-static/include/swift/Markup/LineList.h'
'../include/swift/Markup/XMLUtils.h' -> '/nix/store/36kvgbcq154qsv6r8xqlg12m0pnvykg1-swiftc-6.2.4-static/include/swift/Markup/XMLUtils.h'
'../include/swift/Markup/AST.h' -> '/nix/store/36kvgbcq154qsv6r8xqlg12m0pnvykg1-swiftc-6.2.4-static/include/swift/Markup/AST.h'
'../include/swift/Markup/ASTNodes.def' -> '/nix/store/36kvgbcq154qsv6r8xqlg12m0pnvykg1-swiftc-6.2.4-static/include/swift/Markup/ASTNodes.def'
'../include/swift/RemoteAST/RemoteAST.h' -> '/nix/store/36kvgbcq154qsv6r8xqlg12m0pnvykg1-swiftc-6.2.4-static/include/swift/RemoteAST/RemoteAST.h'
mkdir: cannot create directory '/nix/store/36kvgbcq154qsv6r8xqlg12m0pnvykg1-swiftc-6.2.4-static/include/swift/Bridging': File exists
```

Not sure what it means.
