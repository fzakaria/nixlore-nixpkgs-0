From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] javaPackages.compiler.openjdk11: 11.0.31+0 -> 11.0.30+7
Date: Wed, 15 Apr 2026 05:36:57 +0000
Message-ID: <483864.c4249518693@nixpkgs.nixlore.dev>
In-Reply-To: <483864@nixpkgs.nixlore.dev>
References: <483864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483864#issuecomment-4249518693
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did they reverted the version due to bugs? I am seeing many sigsegv with jdk11 recently 
```
> # A fatal error has been detected by the Java Runtime E…
┃        > #
┃        > #  SIGSEGV (0xb) at pc=0x00007ffff78a45c0, pid=42, tid=…
┃        > #
┃        > # JRE version: OpenJDK Runtime Environment (11.0.30) (b…
┃        > # Java VM: OpenJDK 64-Bit Server VM (11.0.30+0-adhoc..s…
┃        > # Problematic frame:
┃        > # V  [libjvm.so+0xdef5c0]  ObjectSynchronizer::inflate(…
┃        > #
┃        > # No core dump will be written. Core dumps have been di…
┃        > #
┃        > # An error report file with more information is saved a…
┃        > # /build/source/hs_err_pid42.log
┃        > #
┃        > # If you would like to submit a bug report, please visi…
┃        > #   https://bugreport.java.com/bugreport/crash.jsp
┃        > #
┃        > /nix/store/s2grcjv8pklvkajk3mkh75aja5dppx6z-stdenv-linu…
┃        For full logs, run:
```
@edwtjo @Infinidoge @FliegendeWurst @chayleaf @tomodachi94 @msgilligan
