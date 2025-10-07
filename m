From: "Tuco106" <Tuco106@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: fix build with cmake 4
Date: Tue, 07 Oct 2025 20:02:13 +0000
Message-ID: <449437.c3378522488@nixpkgs.nixlore.dev>
In-Reply-To: <449437@nixpkgs.nixlore.dev>
References: <449437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449437#issuecomment-3378522488
X-GitHub-Login: Tuco106
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get the following error since I switched the source from nixos-unstable to master in the build phase of jcef-jetbrains-1014 for idea-ultimate-2025.2.2. on x86_64-linux
@liff do you have any ideas if this problem is caused by this commit?
```
jcef-jetbrains>     [javac] /build/source/java/com/jetbrains/cef/remote/thrift_codegen/ClientHandlers.java:4972: error: wrong number of type arguments; required 2
jcef-jetbrains>     [javac]     protected Processor(I iface, java.util.Map<java.lang.String, com.jetbrains.cef.remote.thrift.ProcessFunction<I, ? extends com.jetbrains.cef.remote.thrift.TBase, ? extends com.jetbrains.cef.remote.thrift.TBase>> processMap) {
jcef-jetbrains>     [javac]                                                                                                                 ^
jcef-jetbrains>     [javac] /build/source/java/com/jetbrains/cef/remote/thrift_codegen/ClientHandlers.java:4976: error: wrong number of type arguments; required 2
jcef-jetbrains>     [javac]     private static <I extends Iface> java.util.Map<java.lang.String, com.jetbrains.cef.remote.thrift.ProcessFunction<I, ? extends com.jetbrains.cef.remote.thrift.TBase, ? extends com.jetbrains.cef.remote.thrift.TBase>> getProcessMap(java.util.Map<java.lang.String, com.jetbrains.cef.remote.thrift.ProcessFunction<I, ? extends  com.jetbrains.cef.remote.thrift.TBase, ? extends com.jetbrains.cef.remote.thrift.TBase>> processMap) {
jcef-jetbrains>     [javac]     
```
