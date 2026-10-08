From: "tbaldwin-dev" <tbaldwin-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: 12.1.2 -> 12.1.4
Date: Thu, 08 Oct 2026 06:34:28 +0000
Message-ID: <563623.rc4215678120@nixpkgs.nixlore.dev>
In-Reply-To: <563623.patch.6641e07562b9@nixpkgs.nixlore.dev>
References: <563623@nixpkgs.nixlore.dev> <563623.patch.6641e07562b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563623#discussion_r4215678120
X-GitHub-Login: tbaldwin-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/build.nix b/pkgs/tools/security/ghidra/build.nix

These are not epoch times and dates. They are the date and time of the last commit. These file names should definitely be changed it is very confusing what they actually represent with those names. See the result of their usage below:

```
cat /nix/store/h8c0z31nabjzijq65zndvlcdqzns3bxh-ghidra-12.1.4.check/lib/ghidra/Ghidra/application.properties
application.name=Ghidra
application.version=12.1.4
application.release.name=NIX
application.layout.version=3
application.gradle.min=8.5
application.gradle.max=
application.java.min=21
application.java.max=
application.java.compiler=21
application.python.supported=3.14, 3.13, 3.12, 3.11, 3.10, 3.9
application.build.date=2026-Sep-11
application.build.date.short=20260911
application.revision.ghidra=8b6bbb857accdfa20dc5b2f5dea471178c2e9fbc
```
