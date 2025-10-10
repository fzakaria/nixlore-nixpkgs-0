From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] swiftPackages.*: 5.8 -> 5.10.1
Date: Fri, 10 Oct 2025 23:23:08 +0000
Message-ID: <447292.c3392570230@nixpkgs.nixlore.dev>
In-Reply-To: <447292@nixpkgs.nixlore.dev>
References: <447292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447292#issuecomment-3392570230
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do see one concerning warning in the logs (on darwin at least):

```
CMake Warning at SwiftCompilerSources/CMakeLists.txt:117 (message):
  Building with an outdated Darwin SDK: libc++ missing from the OSX SDK.
  Will use libc++ from the toolchain.
Call Stack (most recent call first):
  SwiftCompilerSources/CMakeLists.txt:317 (add_swift_compiler_modules_library)


ERRORlibc++ not found in the toolchain.
```
It doesn't seem to cause any issues and the build still succeeds, but it is there
