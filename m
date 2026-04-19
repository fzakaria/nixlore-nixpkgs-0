From: "nadja-y" <nadja-y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] leanPackages.lean4: 4.29.0 -> 4.30.0
Date: Sun, 19 Apr 2026 19:44:35 +0000
Message-ID: <511524.c4276676158@nixpkgs.nixlore.dev>
In-Reply-To: <511524@nixpkgs.nixlore.dev>
References: <511524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511524#issuecomment-4276676158
X-GitHub-Login: nadja-y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xhalo32 re: https://github.com/NixOS/nixpkgs/pull/497946#issuecomment-4201619166 — this PR fixes the batteries link error. The [manual section](https://github.com/NixOS/nixpkgs/blob/dae12594f0266470a602a3e2a730196bb2f29f9a/doc/languages-frameworks/lean4.section.md) covers `buildLakePackage` usage. The `lean.nix` overlay is no longer needed; `leanPackages.lean4` includes the patched toolchain that enables LSP integration.
