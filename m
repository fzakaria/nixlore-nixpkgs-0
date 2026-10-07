From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tblite: fix gcc 16 compatibility
Date: Wed, 07 Oct 2026 12:56:48 +0000
Message-ID: <571284.c6038384219@nixpkgs.nixlore.dev>
In-Reply-To: <571284@nixpkgs.nixlore.dev>
References: <571284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571284#issuecomment-6038384219
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 571284`
Commit: `d8fccc86f9f9afb631a779fa43a8c0145be90306`

---
### `x86_64-linux`

  ❌ 4 packages failed to build:

- tblite
- xtb
- python314Packages.tblite
- python313Packages.tblite

  ✅ 1 package built:

- cp2k

---
### `aarch64-linux`

  ✅ 4 packages built:

- tblite
- xtb
- python314Packages.tblite
- python313Packages.tblite

---

tblite
<pre>[86-90/90] 🌕 unit - tblite:ipea1-xtb                                 1s
86/90 api - tblite:C-API                              OK              0.95s
[87-90/90] 🌖 unit - tblite:ipea1-xtb                                 1s
87/90 unit - tblite:gfn1-xtb                          OK              1.15s
[88-90/90] 🌗 unit - tblite:ipea1-xtb                                 1s
88/90 unit - tblite:ipea1-xtb                         OK              1.34s
[89-90/90] 🌘 unit - tblite:hamiltonian                               1s
89/90 unit - tblite:coulomb-multipole                 OK              1.50s
[90/90] 🌑 unit - tblite:hamiltonian                                  1s
90/90 unit - tblite:hamiltonian                       OK              1.54s

Summary of Failures:

74/90 cli - tblite:xtbml-xyz-cli-arg          FAIL            0.02s   exit status 1

Ok:                82
Expected Fail:     7
Fail:              1

Full log written to /build/source/build/meson-logs/testlog.txt</pre>
