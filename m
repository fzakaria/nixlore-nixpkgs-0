From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] caesium-image-compressor: init at 2.8.5
Date: Wed, 30 Jul 2025 04:26:27 +0000
Message-ID: <429347.r3069845164@nixpkgs.nixlore.dev>
In-Reply-To: <429347@nixpkgs.nixlore.dev>
References: <429347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429347#pullrequestreview-3069845164
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

4ae2d670602547eafd9d629e80a5410a8f87c5fb builds but won't run on aarch64-darwin.  Maybe patchelf can help with this?

```
dyld: Library not loaded: /private/tmp/nix-build-libcaesium-0.17.4.drv-0/source/target/aarch64-apple-darwin/release/deps/libcaesium.dylib
  Referenced from: /nix/store/b25sghqcxnmm0ip5dq5gznga34rrvc39-caesium-image-compressor-2.8.5/bin/Caesium Image Compressor
```
