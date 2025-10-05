From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zerotierone: 1.14.2 -> 1.16.0
Date: Sun, 05 Oct 2025 11:59:59 +0000
Message-ID: <448725.r3302367754@nixpkgs.nixlore.dev>
In-Reply-To: <448725@nixpkgs.nixlore.dev>
References: <448725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448725#pullrequestreview-3302367754
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for packaging this so quickly! Working for me on x86_64-linux.

## `nixpkgs-review` result for [#448725](https://github.com/NixOS/nixpkgs/pull/448725)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 448725`
Commit: [`438574fe48f8b3e31eb5fc7af9da3039978d78bf`](https://github.com/NixOS/nixpkgs/commit/438574fe48f8b3e31eb5fc7af9da3039978d78bf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/438574fe48f8b3e31eb5fc7af9da3039978d78bf..pull/448725/head))
Merge: [`47feb34fe7db24396ddbc87a1f5dc7bd967298ef`](https://github.com/NixOS/nixpkgs/commit/47feb34fe7db24396ddbc87a1f5dc7bd967298ef)

Logs: https://github.com/keenanweaver/nixpkgs-review-gha/actions/runs/18258247626

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- zerotierone
- zerotierone.man

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- zerotierone
- zerotierone.man

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- zerotierone
- zerotierone.man

---

Error logs: `x86_64-darwin`

zerotierone
<pre>[identity] Locally validate identity: PASS
[identity] Generate identity... (took 613ms): 359771720d:0:c0e243449ca94882ca07090059550ed9f629a747280d5246bb235cafd999106369e6d9df12222074ad1e16c34e4c91e5c46894e619aa00b5f6267e60052e9da9:a550cd516a557289cd4b8d5203bec73825315114f6684789b716f988eff0c14a7d7938c4e9efa0354b51b7305bcd8b161d057ff4fba42df194d4cd4e8e4696f7
[identity] Locally validate identity: PASS
[identity] Generate identity... (took 178ms): b51ea42888:0:eb1caeb18d1e006cab739ee59a438986da9f23094d80c0e1703257b9ab010c5985d4334e574982742a2dd8c94687948a0318979a3359d7251a348c54f1f0ab03:177d91a06fb3293fccddaeb2a7bc21f578860801b6bdb1fb19751cc84b18a420dbe7821a4e7137f9b3f0db201ffbfb567a7b4f15216993b9b0d0edd0dc3830db
[identity] Locally validate identity: PASS
[identity] Serialize and deserialize (w/private): PASS
[identity] Serialize and deserialize (no private): PASS
[identity] Serialize and deserialize (ASCII w/private): PASS
[identity] Serialize and deserialize (ASCII no private): PASS
[certificate] Generating identity to act as authority... 8b62705864
[certificate] Generating identities A and B... 4d210111a3, 7223b680f9
[certificate] Generating certificates A and B...
[certificate] Signing certificates A and B with authority...
[certificate] A agrees with B and B with A... yes, yes.
[certificate] Generating two certificates that should not agree...
[certificate] A agrees with B and B with A... no, no.
[phy] Creating phy endpoint...
[phy] Binding UDP listen socket to 127.0.0.1/60002... FAILED.

SOMETHING FAILED!</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- zerotierone
- zerotierone.man

---

Error logs: `aarch64-darwin`

zerotierone
<pre>[identity] Locally validate identity: PASS
[identity] Generate identity... (took 91ms): bd8a1c8ae6:0:2a94382a06d62bdb79c70a8f5ab57a73a0d19a44015a990583dd4c2119d84831f67b417796347fb96ca0ab80ee788b46f8dc500d328e99160cc0b5e6e12f948d:1cf7220221c6d51efcb50bfe02c3beed07dad2d273e702ce8f09e0d9bd740b55293a40b3fd7ecae3c8eb1110160efd1398925a4eac0505a4003214564c68597a
[identity] Locally validate identity: PASS
[identity] Generate identity... (took 297ms): 825273f919:0:78efb9b26fea75e385d2199e0cbdd5ed5063d431680a6c2d25b7ca8717b95e029d67b3720b525d771ab620fb238e6829876842d93725a90bc6e77b2a1c09fdaf:8b355c1fe61fb155cc6b434c1ead5225b95b6f25004724c00863a1110ba4422152de512c6343aa79f0d5b63a449fdd6cb93775144c7d233a49893c29a7d59d94
[identity] Locally validate identity: PASS
[identity] Serialize and deserialize (w/private): PASS
[identity] Serialize and deserialize (no private): PASS
[identity] Serialize and deserialize (ASCII w/private): PASS
[identity] Serialize and deserialize (ASCII no private): PASS
[certificate] Generating identity to act as authority... d04fb494b6
[certificate] Generating identities A and B... 7f26bb350a, 1ea809f6b4
[certificate] Generating certificates A and B...
[certificate] Signing certificates A and B with authority...
[certificate] A agrees with B and B with A... yes, yes.
[certificate] Generating two certificates that should not agree...
[certificate] A agrees with B and B with A... no, no.
[phy] Creating phy endpoint...
[phy] Binding UDP listen socket to 127.0.0.1/60002... FAILED.

SOMETHING FAILED!</pre>

Reviewed-by: keenanweaver <keenanweaver@users.noreply.github.com>
