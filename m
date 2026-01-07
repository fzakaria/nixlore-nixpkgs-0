From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rstudio: 2025.09.2+418 -> 2026.01.0+392
Date: Wed, 07 Jan 2026 18:52:54 +0000
Message-ID: <477606.c3720296014@nixpkgs.nixlore.dev>
In-Reply-To: <477606@nixpkgs.nixlore.dev>
References: <477606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477606#issuecomment-3720296014
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting this now, no idea what it comes from 

```
[ 42%] Linking CXX executable rpostback
Undefined symbols for architecture arm64:
  "_OBJC_CLASS_$_NSNumber", referenced from:
      objc-class-ref in librstudio-core.a(Keychain.mm.o)
ld: symbol(s) not found for architecture arm64
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [src/cpp/session/postback/CMakeFiles/rpostback.dir/build.make:140: src/cpp/session/postback/rpostback] Error 1
make[1]: *** [CMakeFiles/Makefile2:1634: src/cpp/session/postback/CMakeFiles/rpostback.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
```
