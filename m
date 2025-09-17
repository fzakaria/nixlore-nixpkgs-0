From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Java 25 Support Tracking Issue
Date: Wed, 17 Sep 2025 22:07:32 +0000
Message-ID: <430389.c3304698501@nixpkgs.nixlore.dev>
In-Reply-To: <430389@nixpkgs.nixlore.dev>
References: <430389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430389#issuecomment-3304698501
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why do we prioritize these 5 JDKs? Reasons are:

* openjdk -- the upstream Open Source,  reference build for JDK
* temurin-bin -- popular Open Source pre-built distribution which Nixpkgs uses to bootstrap OpenJDK
* zulu -- popular Open Source pre-built distribution with JavaFX. On Darwin, Nixpkgs aliases `jdk` to `zulu`
* graalvm-ce -- Open Source "community edition" of GraalVM that provides the `native-image` compiler
* graalvm-oracle -- non-free GraalVM, but provides binaries during Early Access
