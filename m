From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Merge coq-modules and rocq-modules derivations
Date: Wed, 22 Jul 2026 22:34:24 +0000
Message-ID: <541797.c5052304235@nixpkgs.nixlore.dev>
In-Reply-To: <541797@nixpkgs.nixlore.dev>
References: <541797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541797#issuecomment-5052304235
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even if this PR is almost ready, it will need changes to `config-parser-1.0.0/overlays.nix` in the [Coq Nix Toolbox](https://github.com/rocq-community/coq-nix-toolbox) to adapt it to the `coq` derivation not being the cornerstone of `coqPackages` anymore for versions of Rocq >= 9. (cc @CohenCyril: maybe you have an opinion on whether the solutions laid out in this PR are compatible with the simplifications that we discussed.)
