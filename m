From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] gogup: 1.10.5 -> 1.11.0
Date: Wed, 02 Dec 2026 04:10:22 +0000
Message-ID: <596405.c7334632690@nixpkgs.nixlore.dev>
In-Reply-To: <596405@nixpkgs.nixlore.dev>
References: <596405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596405#issuecomment-7334632690
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 596405`
Commit: `c380155f9d730919dc3ddd6b81207eebd5a5a66a`

---
### `x86_64-linux`

  ✅ 1 package built:

- gogup

---
### `aarch64-linux`

  ✅ 1 package built:

- gogup

---
### `x86_64-darwin`

  ❌ 1 package failed to build:

- gogup

---
### `aarch64-darwin`

  ✅ 1 package built:

- gogup

---

gogup
<pre>dyld[63928]: Library not loaded: /System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation
  Referenced from: &lt;92001723-6815-341C-9D8C-365FB7A9D56F&gt; /nix/store/p1y9nknrnd66dgbw0jw9dgajipr4lffh-bash-5.3p9/bin/bash
  Reason: tried: &#x27;/System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation&#x27; (no such file, no dyld cache)</pre>
