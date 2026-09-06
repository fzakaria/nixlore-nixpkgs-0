From: "mlncn" <mlncn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tine: init at 0.6.2
Date: Sun, 06 Sep 2026 03:13:09 +0000
Message-ID: <544077.c5556561050@nixpkgs.nixlore.dev>
In-Reply-To: <544077@nixpkgs.nixlore.dev>
References: <544077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544077#issuecomment-5556561050
X-GitHub-Login: mlncn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried to test and ran into a problem, but let me be clear: I have no idea what i'm doing.

```
# nix shell github:fcosanabria/nixpkgs/init-tine#tine --extra-experimental-features nix-command --extra-experimental-features flakes
error: Cannot build '/nix/store/pid9g252akppq5mvhn7ifyxicqmjk01f-tine-0.6.2.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/n0z7kqpzikj72m2z59gpic6p1pw3ff5n-tine-0.6.2
       Last 25 log lines:
       >
       >   thread 'main' (3644) panicked at /build/tine-0.6.2-vendor/source-registry-0/x11-2.21.0/build.rs:42:14:
       >   called `Result::unwrap()` on an `Err` value:
       >   pkg-config exited with status code 1
       >   > PKG_CONFIG_ALLOW_SYSTEM_LIBS=1 PKG_CONFIG_ALLOW_SYSTEM_CFLAGS=1 pkg-config --libs --cflags x11 'x11 >= 1.4.99.1'
       >
       >   pkg-config output:
       >     Package x11 was not found in the pkg-config search path.
       >     Perhaps you should add the directory containing `x11.pc'
       >     to the PKG_CONFIG_PATH environment variable
       >     No package 'x11' found
       >     Package x11 was not found in the pkg-config search path.
       >     Perhaps you should add the directory containing `x11.pc'
       >     to the PKG_CONFIG_PATH environment variable
       >     No package 'x11' found
       >
       >   The system library `x11` required by crate `x11` was not found.
       >   The file `x11.pc` needs to be installed and the PKG_CONFIG_PATH environment variable must contain its parent directory.
       >   The PKG_CONFIG_PATH environment variable is not set.
```
