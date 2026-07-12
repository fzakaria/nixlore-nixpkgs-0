From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] age-plugin-se: 0.1.4 -> 0.2.1
Date: Sun, 12 Jul 2026 21:46:16 +0000
Message-ID: <539100.c4952894122@nixpkgs.nixlore.dev>
In-Reply-To: <539100@nixpkgs.nixlore.dev>
References: <539100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539100#issuecomment-4952894122
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 539100`
Commit: `26b036dbcfeb481d70c4987e6a2a7e7b0618bb8d`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- age-plugin-se

---
### `aarch64-linux`

  :x: 1 package failed to build:

- age-plugin-se

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- age-plugin-se

---

age-plugin-se
<pre>[363/368] Compiling a_int.c
[364/368] Compiling curve25519.c
[365/368] Compiling bcm.c
[367/369] Compiling CryptoBoringWrapper BoringSSLAEAD.swift
[368/370] Compiling Crypto AES-GCM.swift
/build/source/swift-crypto/Sources/Crypto/AEADs/AES/GCM/BoringSSL/AES-GCM_boring.swift:18:22: warning: using &#x27;@_implementationOnly&#x27; without enabling library evolution for &#x27;Crypto&#x27; may lead to instability during execution
@_implementationOnly import CryptoBoringWrapper
                     ^
/build/source/swift-crypto/Sources/Crypto/AEADs/ChachaPoly/BoringSSL/ChaChaPoly_boring.swift:19:22: warning: using &#x27;@_implementationOnly&#x27; without enabling library evolution for &#x27;Crypto&#x27; may lead to instability during execution
@_implementationOnly import CryptoBoringWrapper
                     ^
[369/371] Compiling age_plugin_se Base64.swift
/build/source/Sources/Plugin.swift:24:25: error: value of type &#x27;Date&#x27; has no member &#x27;ISO8601Format&#x27;
    let createdAt = now.ISO8601Format()
                    ~~~ ^~~~~~~~~~~~~
/build/source/Sources/Stream.swift:2:19: remark: &#x27;@preconcurrency&#x27; attribute on module &#x27;Foundation&#x27; is unused
  @preconcurrency import Foundation
  ~~~~~~~~~~~~~~~~^

error: fatalError</pre>
