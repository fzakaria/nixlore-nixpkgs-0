From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mongodb-ce: 8.2.7 -> 8.2.11
Date: Sat, 27 Jun 2026 08:45:44 +0000
Message-ID: <521695.c4816172249@nixpkgs.nixlore.dev>
In-Reply-To: <521695@nixpkgs.nixlore.dev>
References: <521695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521695#issuecomment-4816172249
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dear @NixOS/darwin-maintainers , I might need some help here to get the Darwin builds working again.

Log:
```
  mongodb-macos-x86_64> structuredAttrs is enabled
  mongodb-macos-x86_64> 
  mongodb-macos-x86_64> trying https://fastdl.mongodb.org/osx/mongodb-macos-x86_64-8.2.11.tgz
  mongodb-macos-x86_64>   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
  mongodb-macos-x86_64>                                  Dload  Upload  Total   Spent   Left   Speed
  mongodb-macos-x86_64> 100 83.75M 100 83.75M   0      0 14.89M      0   00:05   00:05         15.25M
  building '/nix/store/4m0hvqjx7ikk82dvd8dv2qrkbsh81qkj-mongodb-ce-8.2.11.drv'...
  mongodb-ce> Using versionCheckHook
  mongodb-ce> Running phase: unpackPhase
  mongodb-ce> unpacking source archive /nix/store/q2vxjbb63j05gfvdjlzy6lq4mwv99h09-mongodb-macos-x86_64-8.2.11.tgz
  mongodb-ce> tar: Ignoring unknown extended header keyword 'LIBARCHIVE.xattr.com.apple.cs.CodeSignature'
  mongodb-ce> tar: Ignoring unknown extended header keyword 'LIBARCHIVE.xattr.com.apple.cs.CodeRequirements-1'
  mongodb-ce> tar: Ignoring unknown extended header keyword 'LIBARCHIVE.xattr.com.apple.cs.CodeRequirements'
  mongodb-ce> tar: Ignoring unknown extended header keyword 'LIBARCHIVE.xattr.com.apple.cs.CodeEntitlements'
  mongodb-ce> tar: Ignoring unknown extended header keyword 'LIBARCHIVE.xattr.com.apple.cs.CodeDirectory'
  mongodb-ce> tar: Ignoring unknown extended header keyword 'LIBARCHIVE.xattr.com.apple.cs.CodeSignature'
  mongodb-ce> tar: Ignoring unknown extended header keyword 'LIBARCHIVE.xattr.com.apple.cs.CodeRequirements-1'
  mongodb-ce> tar: Ignoring unknown extended header keyword 'LIBARCHIVE.xattr.com.apple.cs.CodeRequirements'
  mongodb-ce> tar: Ignoring unknown extended header keyword 'LIBARCHIVE.xattr.com.apple.cs.CodeEntitlements'
  mongodb-ce> tar: Ignoring unknown extended header keyword 'LIBARCHIVE.xattr.com.apple.cs.CodeDirectory'
  mongodb-ce> tar: Ignoring unknown extended header keyword 'LIBARCHIVE.xattr.com.apple.cs.CodeSignature'
  mongodb-ce> tar: Ignoring unknown extended header keyword 'LIBARCHIVE.xattr.com.apple.cs.CodeRequirements-1'
  mongodb-ce> tar: Ignoring unknown extended header keyword 'LIBARCHIVE.xattr.com.apple.cs.CodeRequirements'
  mongodb-ce> tar: Ignoring unknown extended header keyword 'LIBARCHIVE.xattr.com.apple.cs.CodeEntitlements'
  mongodb-ce> tar: Ignoring unknown extended header keyword 'LIBARCHIVE.xattr.com.apple.cs.CodeDirectory'
  mongodb-ce> tar: Ignoring unknown extended header keyword 'LIBARCHIVE.xattr.com.apple.cs.CodeSignature'
  mongodb-ce> tar: Ignoring unknown extended header keyword 'LIBARCHIVE.xattr.com.apple.cs.CodeRequirements-1'
  mongodb-ce> tar: Ignoring unknown extended header keyword 'LIBARCHIVE.xattr.com.apple.cs.CodeRequirements'
  mongodb-ce> tar: Ignoring unknown extended header keyword 'LIBARCHIVE.xattr.com.apple.cs.CodeEntitlements'
  mongodb-ce> tar: Ignoring unknown extended header keyword 'LIBARCHIVE.xattr.com.apple.cs.CodeDirectory'
  mongodb-ce> tar: Ignoring unknown extended header keyword 'LIBARCHIVE.xattr.com.apple.cs.CodeSignature'
  mongodb-ce> tar: Ignoring unknown extended header keyword 'LIBARCHIVE.xattr.com.apple.cs.CodeRequirements-1'
  mongodb-ce> tar: Ignoring unknown extended header keyword 'LIBARCHIVE.xattr.com.apple.cs.CodeRequirements'
  mongodb-ce> tar: Ignoring unknown extended header keyword 'LIBARCHIVE.xattr.com.apple.cs.CodeEntitlements'
  mongodb-ce> tar: Ignoring unknown extended header keyword 'LIBARCHIVE.xattr.com.apple.cs.CodeDirectory'
  mongodb-ce> tar: Ignoring unknown extended header keyword 'LIBARCHIVE.xattr.com.apple.cs.CodeSignature'
  mongodb-ce> tar: Ignoring unknown extended header keyword 'LIBARCHIVE.xattr.com.apple.cs.CodeRequirements-1'
  mongodb-ce> tar: Ignoring unknown extended header keyword 'LIBARCHIVE.xattr.com.apple.cs.CodeRequirements'
  mongodb-ce> tar: Ignoring unknown extended header keyword 'LIBARCHIVE.xattr.com.apple.cs.CodeEntitlements'
  mongodb-ce> tar: Ignoring unknown extended header keyword 'LIBARCHIVE.xattr.com.apple.cs.CodeDirectory'
  mongodb-ce> source root is mongodb-macos-x86_64--8.2.11
  mongodb-ce> setting SOURCE_DATE_EPOCH to timestamp 1781128181 of file "mongodb-macos-x86_64--8.2.11/bin/mongos"
  mongodb-ce> Running phase: patchPhase
  mongodb-ce> Running phase: configurePhase
  mongodb-ce> no configure script, doing nothing
  mongodb-ce> Running phase: buildPhase
  mongodb-ce> no Makefile or custom buildPhase, doing nothing
  mongodb-ce> Running phase: installPhase
  mongodb-ce> Running phase: fixupPhase
  mongodb-ce> checking for references to /nix/build/nix-5689-1563741442/ in /nix/store/77zj51dfd34p978r01kgz4hpprl03fld-mongodb-ce-8.2.11...
  mongodb-ce> patching script interpreter paths in /nix/store/77zj51dfd34p978r01kgz4hpprl03fld-mongodb-ce-8.2.11
  mongodb-ce> Running phase: installCheckPhase
  mongodb-ce> Executing versionCheckPhase
  mongodb-ce> Did not find version 8.2.11 in the output of the command /nix/store/77zj51dfd34p978r01kgz4hpprl03fld-mongodb-ce-8.2.11/bin/mongod --version
  mongodb-ce> Auto configuration failed
  mongodb-ce> 8819364352:error:02FFF001:system library:func(4095):Operation not permitted:/AppleInternal/Library/BuildRoots/4~B5vGugAacBqx1Rv6ZIrYmRaiDWoWCZgo6c_MR5I/Library/Caches/com.apple.xbs/Sources/libressl/libressl-3.3/crypto/bio/bss_file.c:122:fopen('/private/etc/ssl/openssl.cnf', 'rb')
  mongodb-ce> 8819364352:error:20FFF002:BIO routines:CRYPTO_internal:system lib:/AppleInternal/Library/BuildRoots/4~B5vGugAacBqx1Rv6ZIrYmRaiDWoWCZgo6c_MR5I/Library/Caches/com.apple.xbs/Sources/libressl/libressl-3.3/crypto/bio/bss_file.c:127:
  mongodb-ce> 8819364352:error:0EFFF002:configuration file routines:CRYPTO_internal:system lib:/AppleInternal/Library/BuildRoots/4~B5vGugAacBqx1Rv6ZIrYmRaiDWoWCZgo6c_MR5I/Library/Caches/com.apple.xbs/Sources/libressl/libressl-3.3/crypto/conf/conf_def.c:202:
  mongodb-ce> Did not find version 8.2.11 in the output of the command /nix/store/77zj51dfd34p978r01kgz4hpprl03fld-mongodb-ce-8.2.11/bin/mongod --help
  mongodb-ce> Auto configuration failed
  mongodb-ce> 8818975232:error:02FFF001:system library:func(4095):Operation not permitted:/AppleInternal/Library/BuildRoots/4~B5vGugAacBqx1Rv6ZIrYmRaiDWoWCZgo6c_MR5I/Library/Caches/com.apple.xbs/Sources/libressl/libressl-3.3/crypto/bio/bss_file.c:122:fopen('/private/etc/ssl/openssl.cnf', 'rb')
  mongodb-ce> 8818975232:error:20FFF002:BIO routines:CRYPTO_internal:system lib:/AppleInternal/Library/BuildRoots/4~B5vGugAacBqx1Rv6ZIrYmRaiDWoWCZgo6c_MR5I/Library/Caches/com.apple.xbs/Sources/libressl/libressl-3.3/crypto/bio/bss_file.c:127:
  mongodb-ce> 8818975232:error:0EFFF002:configuration file routines:CRYPTO_internal:system lib:/AppleInternal/Library/BuildRoots/4~B5vGugAacBqx1Rv6ZIrYmRaiDWoWCZgo6c_MR5I/Library/Caches/com.apple.xbs/Sources/libressl/libressl-3.3/crypto/conf/conf_def.c:202:
  error: Cannot build '/nix/store/4m0hvqjx7ikk82dvd8dv2qrkbsh81qkj-mongodb-ce-8.2.11.drv'.
         Reason: builder failed with exit code 2.
         Output paths:
           /nix/store/77zj51dfd34p978r01kgz4hpprl03fld-mongodb-ce-8.2.11
         Last 25 log lines:
         > tar: Ignoring unknown extended header keyword 'LIBARCHIVE.xattr.com.apple.cs.CodeEntitlements'
         > tar: Ignoring unknown extended header keyword 'LIBARCHIVE.xattr.com.apple.cs.CodeDirectory'
         > source root is mongodb-macos-x86_64--8.2.11
         > setting SOURCE_DATE_EPOCH to timestamp 1781128181 of file "mongodb-macos-x86_64--8.2.11/bin/mongos"
         > Running phase: patchPhase
         > Running phase: configurePhase
         > no configure script, doing nothing
         > Running phase: buildPhase
         > no Makefile or custom buildPhase, doing nothing
         > Running phase: installPhase
         > Running phase: fixupPhase
         > checking for references to /nix/build/nix-5689-1563741442/ in /nix/store/77zj51dfd34p978r01kgz4hpprl03fld-mongodb-ce-8.2.11...
         > patching script interpreter paths in /nix/store/77zj51dfd34p978r01kgz4hpprl03fld-mongodb-ce-8.2.11
         > Running phase: installCheckPhase
         > Executing versionCheckPhase
         > Did not find version 8.2.11 in the output of the command /nix/store/77zj51dfd34p978r01kgz4hpprl03fld-mongodb-ce-8.2.11/bin/mongod --version
         > Auto configuration failed
         > 8819364352:error:02FFF001:system library:func(4095):Operation not permitted:/AppleInternal/Library/BuildRoots/4~B5vGugAacBqx1Rv6ZIrYmRaiDWoWCZgo6c_MR5I/Library/Caches/com.apple.xbs/Sources/libressl/libressl-3.3/crypto/bio/bss_file.c:122:fopen('/private/etc/ssl/openssl.cnf', 'rb')
         > 8819364352:error:20FFF002:BIO routines:CRYPTO_internal:system lib:/AppleInternal/Library/BuildRoots/4~B5vGugAacBqx1Rv6ZIrYmRaiDWoWCZgo6c_MR5I/Library/Caches/com.apple.xbs/Sources/libressl/libressl-3.3/crypto/bio/bss_file.c:127:
         > 8819364352:error:0EFFF002:configuration file routines:CRYPTO_internal:system lib:/AppleInternal/Library/BuildRoots/4~B5vGugAacBqx1Rv6ZIrYmRaiDWoWCZgo6c_MR5I/Library/Caches/com.apple.xbs/Sources/libressl/libressl-3.3/crypto/conf/conf_def.c:202:
         > Did not find version 8.2.11 in the output of the command /nix/store/77zj51dfd34p978r01kgz4hpprl03fld-mongodb-ce-8.2.11/bin/mongod --help
         > Auto configuration failed
         > 8818975232:error:02FFF001:system library:func(4095):Operation not permitted:/AppleInternal/Library/BuildRoots/4~B5vGugAacBqx1Rv6ZIrYmRaiDWoWCZgo6c_MR5I/Library/Caches/com.apple.xbs/Sources/libressl/libressl-3.3/crypto/bio/bss_file.c:122:fopen('/private/etc/ssl/openssl.cnf', 'rb')
         > 8818975232:error:20FFF002:BIO routines:CRYPTO_internal:system lib:/AppleInternal/Library/BuildRoots/4~B5vGugAacBqx1Rv6ZIrYmRaiDWoWCZgo6c_MR5I/Library/Caches/com.apple.xbs/Sources/libressl/libressl-3.3/crypto/bio/bss_file.c:127:
         > 8818975232:error:0EFFF002:configuration file routines:CRYPTO_internal:system lib:/AppleInternal/Library/BuildRoots/4~B5vGugAacBqx1Rv6ZIrYmRaiDWoWCZgo6c_MR5I/Library/Caches/com.apple.xbs/Sources/libressl/libressl-3.3/crypto/conf/conf_def.c:202:
         For full logs, run:
           nix log /nix/store/4m0hvqjx7ikk82dvd8dv2qrkbsh81qkj-mongodb-ce-8.2.11.drv
  error: Cannot build '/nix/store/qm4y8g05lshwdinrp8f4hdgqxhw22h8s-review-shell.drv'.
         Reason: 1 dependency failed.
         Output paths:
           /nix/store/6mkf696yvg2bsa2mc1bjnv2jk0c16l78-review-shell
  error: Build failed due to failed dependency
  1 package failed to build:
  mongodb-ce
```
