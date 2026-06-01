From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] jextract: fix build on Darwin
Date: Mon, 01 Jun 2026 02:57:16 +0000
Message-ID: <526581.c4589198682@nixpkgs.nixlore.dev>
In-Reply-To: <526581@nixpkgs.nixlore.dev>
References: <526581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526581#issuecomment-4589198682
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI @msgilligan  for this and https://github.com/NixOS/nixpkgs/pull/526579 I get:

```
Welcome to Gradle 8.14.4!

Here are the highlights of this release:
 - Java 24 support
 - GraalVM Native Image toolchain selection
 - Enhancements to test reporting
 - Build Authoring improvements

For more details see https://docs.gradle.org/8.14.4/release-notes.html


FAILURE: Build failed with an exception.

* What went wrong:
Gradle could not start your build.
> Could not create service of type FileLockContentionHandler using BasicGlobalScopeServices.createFileLockContentionHandler().
   > java.net.SocketException: Operation not permitted
```

On the aarch64-darwin community builder. Not sure what's up with that but it happens on master too
