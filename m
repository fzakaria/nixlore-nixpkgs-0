From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inventory of Crypto libraries
Date: Sat, 05 Dec 2026 21:30:35 +0000
Message-ID: <598096.c7445725655@nixpkgs.nixlore.dev>
In-Reply-To: <598096@nixpkgs.nixlore.dev>
References: <598096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/598096#issuecomment-7445725655
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

| Library | Version in nixpkgs | Version upstream | Supports PQC | Prefers/Defaults PQC | Rebuilds (`x86_64-linux`) | EOL date | Maintenance state |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `sequoia-sq` | 1.5.1 | 1.5.1, [pr](https://github.com/NixOS/nixpkgs/pull/598119) | yes* | no, `cv25519` |  |  |  |
| `sequoia-wot` | 0.15.0-unstable-2026-02-25 | 0.15.4, [pr](https://github.com/NixOS/nixpkgs/pull/598119) | yes* (since 0.15.3) | N.A. |  |  |  |
| `sequoia-sqv` | 1.5.0 | 1.5.0, [pr](https://github.com/NixOS/nixpkgs/pull/598119) | yes* | N.A. |  |  |  |
| `sequoia-git` | 0.6.0 | 0.6.1, [pr](https://github.com/NixOS/nixpkgs/pull/598119) | yes* (since 0.6.1) | N.A. |  |  |  |
| `sequoia-sop` | 0.38.0 | 0.38.0, [pr](https://github.com/NixOS/nixpkgs/pull/598119) | yes*, via `rfc9980` profile | no, EdDSA profile |  |  |  |
| `sequoia-chameleon-gnupg` | 0.13.1 | 0.13.2, [pr](https://github.com/NixOS/nixpkgs/pull/598119) | no |  |  |  |  |

\* Requires the `crypto-openssl` or `crypto-rust` backend. We build all of these with `crypto-nettle`, which has no PQC support
