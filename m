From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] portablemc: 4.4.1 -> 5.0.3
Date: Fri, 01 May 2026 16:44:34 +0000
Message-ID: <475417.c4360446305@nixpkgs.nixlore.dev>
In-Reply-To: <475417@nixpkgs.nixlore.dev>
References: <475417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475417#issuecomment-4360446305
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fenhl I made `runtimeLibs` and `runtimePrograms` be linux-only, similar to prismlauncher.
Could you check if it works fine? If not, which dependencies are needed on darwin too?

Could you also run with the `-v` flag to see if it's finding the JVMs?
It should look like this:
```
[ INFO ] Found system JVM at /nix/store/84yacbdsnjk9qvhzxj7964rwh3qvvah8-openjdk-25.0.2+10/bin/java, version 25.0.2, compatible
[ INFO ] Found system JVM at /nix/store/c3pl7bqrx3d2rc3dh98z6yaj0mv1p52g-openjdk-21.0.10+7/bin/java, version 21.0.10, incompatible
[ INFO ] Found system JVM at /nix/store/mfg02prkjhwv8z6z36b953h8k34dcfwc-openjdk-17.0.18+8/bin/java, version 17.0.18, incompatible
[ INFO ] Found system JVM at /nix/store/p043q8xlhxcyamvzaaliircwhgzhbzpa-openjdk-8u472-b08/bin/java, version 1.8.0_472, incompatible
```
