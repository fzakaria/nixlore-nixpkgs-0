From: "fenhl" <fenhl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] portablemc: 4.4.1 -> 5.0.3
Date: Mon, 11 May 2026 19:56:53 +0000
Message-ID: <475417.c4424494556@nixpkgs.nixlore.dev>
In-Reply-To: <475417@nixpkgs.nixlore.dev>
References: <475417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475417#issuecomment-4424494556
X-GitHub-Login: fenhl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be working fine now. JVMs look good as well:

```
[ INFO ] Found system JVM at /nix/store/dswnyh8p966zx432y7kqby2v7i0pahqc-zulu-ca-jdk-25.0.0/bin/java, version 25, compatible
[ INFO ] Found system JVM at /nix/store/vnycnlns50zkb0pns9rd7vhpv3m0fxc4-zulu-ca-jdk-21.0.8/bin/java, version 21.0.8, incompatible
[ INFO ] Found system JVM at /nix/store/f3m44k6jy7if29fgpkskislcw0zawi1d-zulu-ca-jdk-17.0.18/bin/java, version 17.0.18, incompatible
[ INFO ] Found system JVM at /nix/store/b5zpqqqafp80lmmmb9zk4gmdh8rr3qvm-zulu-ca-jdk-8.0.422/bin/java, version 1.8.0_422, incompatible
```
