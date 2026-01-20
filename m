From: "ptarjan" <ptarjan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] watchman: 2025.10.13.00 -> 2026.01.19.00
Date: Tue, 20 Jan 2026 10:27:47 +0000
Message-ID: <481833.c3772145905@nixpkgs.nixlore.dev>
In-Reply-To: <481833@nixpkgs.nixlore.dev>
References: <481833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481833#issuecomment-3772145905
X-GitHub-Login: ptarjan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I’m seeing the following on `aarch64-darwin` when building `github:NixOS/nixpkgs/pull/481833/merge#watchman`:
> 
> ```
> error: builder for '/nix/store/55cv7mbzl3rxmdhz9pkr56y9vyplfp30-mvfst-2026.01.19.00.drv' failed with exit code 1;
>        last 9 log lines:
>        > Running phase: unpackPhase
>        > unpacking source archive /nix/store/swh003f1hja5n16mzmwl90cm2czhqpd8-source
>        > source root is source
>        > Running phase: patchPhase
>        > applying patch /nix/store/9ybgjw1i5im4a7gv7m8hcq5mrqadsl5q-glog-0.7.patch
>        > patching file CMakeLists.txt
>        > Hunk #1 succeeded at 54 (offset 2 lines).
>        > patching file cmake/QuicTest.cmake
>        > /nix/store/cn3gmrrjdwv3b7fz0iwvlzki416alr5m-stdenv-darwin/setup: line 269: quic/dsr/CMakeLists.txt: No such file or directory
>        For full logs, run:
>         nix log /nix/store/55cv7mbzl3rxmdhz9pkr56y9vyplfp30-mvfst-2026.01.19.00.drv
> error: 1 dependencies of derivation '/nix/store/h42w691s3y3vc1yzscb3gvh5syhh77rh-fbthrift-2026.01.19.00.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/j8p30jv2lhsh6ql2j4py68f9ma59llbi-fb303-2026.01.19.00.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/43c7f5a6xqgkcqwql2klha9y4mn9zni8-edencommon-2026.01.19.00.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/fpyk19a9i23fbq535rlj172n1j2sndvj-watchman-2026.01.19.00.drv' failed to build
> ```
> 
> I don’t think this is Darwin‐specific, as the patch in `mvfst` isn’t conditional on platform. How did you test the build here?

sorry, I had a fix for that but didn't push it
