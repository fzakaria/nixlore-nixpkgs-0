From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] CONTRIBUTING: disallow LLMs for translations of prose
Date: Wed, 09 Dec 2026 18:16:46 +0000
Message-ID: <599954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599954
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using an LLM for translation can happen on both ends, it doesn't need to happen on the producer side. Doing this on the producer side forces LLM content onto those who don't like to consume it. Doing it on the consumer side, everybody can make their own decision.

Instead of allowing machine translation we should encourage people to write imperfect or even broken English. Basic understanding of the language is a requirement for Nixpkgs development that we can't discuss away, no matter how inclusive we'd like to be. It's about as elementary as basic knowledge of the Nix language - and we're not going to tell people "just write this in TypeScript and have your LLM translate it" either. Without understanding basic English, there is no chance of understanding the codebase.

Also this removes a perceived asymmetry for those writing English in the first place, who are not allowed to use LLMs for corrections right now. This actually has the bad incentive for those who are not mastering the language, yet, to instead write in their own and then translate it, rather than trying to write in English directly. Nobody benefits from that.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/599954
base-commit: a83b1930c9ab26be6862e17fa4c1ed3f6dbb8a16
