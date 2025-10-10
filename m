From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hepmc2: fix minimum cmake version error
Date: Fri, 10 Oct 2025 18:15:15 +0000
Message-ID: <450316.c3391641887@nixpkgs.nixlore.dev>
In-Reply-To: <450316@nixpkgs.nixlore.dev>
References: <450316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450316#issuecomment-3391641887
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 450316`
Commit: [`8cfb5f220b4791ce4f3472fec6e03c5a61e75c49`](https://github.com/NixOS/nixpkgs/commit/8cfb5f220b4791ce4f3472fec6e03c5a61e75c49) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8cfb5f220b4791ce4f3472fec6e03c5a61e75c49..pull/450316/head))
Merge: [`d8f9204277524e6e5779caace8a164f8895f3192`](https://github.com/NixOS/nixpkgs/commit/d8f9204277524e6e5779caace8a164f8895f3192)

Logs: https://github.com/guylamar2006/nixpkgs-review-gha/actions/runs/18414282890

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- hepmc2
- pythia
- sacrifice

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- hepmc2
- pythia
- sacrifice

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- sacrifice

  :white_check_mark: 2 packages built:

- hepmc2
- pythia

---

Error logs: `x86_64-darwin`

sacrifice
<pre>      Pythia8::PTRelVetoedShower::doVetoMPIStep(int, Pythia8::Event const&amp;) in SacrificePlugin_la-PTRelVetoedShower.o
      Pythia8::PTRelVetoedShower::doVetoFSREmission(int, Pythia8::Event const&amp;, int, bool) in SacrificePlugin_la-PTRelVetoedShower.o
      void std::__1::__uninitialized_allocator_relocate[abi:ne190102]&lt;std::__1::allocator&lt;Pythia8::Particle&gt;, Pythia8::Particle&gt;(std::__1::allocator&lt;Pythia8::Particle&gt;&amp;, Pythia8::Particle*, Pythia8::Particle*, Pythia8::Particle*) in SacrificePlugin_la-PTRelVetoedShower.o
      ...
  NOTE: a missing vtable usually means the first non-inline virtual member function has no definition.
  &quot;vtable for Pythia8::UserHooks&quot;, referenced from:
      Pythia8::PoWHEGVetoedShower::PoWHEGVetoedShower() in SacrificePlugin_la-PoWHEGVetoedShower.o
      Pythia8::UserHooks::~UserHooks() in SacrificePlugin_la-PoWHEGVetoedShower.o
      Pythia8::PTRelVetoedShower::PTRelVetoedShower() in SacrificePlugin_la-PTRelVetoedShower.o
      Pythia8::UserHooks::~UserHooks() in SacrificePlugin_la-PTRelVetoedShower.o
      Pythia8::PTRel_boostVetoedShower::PTRel_boostVetoedShower() in SacrificePlugin_la-PTRel_boostVetoedShower.o
      Pythia8::UserHooks::~UserHooks() in SacrificePlugin_la-PTRel_boostVetoedShower.o
      Pythia8::QCDVetoedShower::QCDVetoedShower() in SacrificePlugin_la-QCDVetoedShower.o
      ...
  NOTE: a missing vtable usually means the first non-inline virtual member function has no definition.
ld: symbol(s) not found for architecture x86_64
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
make[1]: *** [Makefile:443: SacrificePlugin.la] Error 1
make[1]: Leaving directory &#x27;/nix/build/nix-8258-2243954620/Sacrifice-1.0.0/UserHooks&#x27;
make: *** [Makefile:427: all-recursive] Error 1</pre>

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- hepmc2
- pythia
