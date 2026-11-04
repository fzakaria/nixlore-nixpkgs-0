From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] maintainers/teams: document evolution and split of cuda team
Date: Wed, 04 Nov 2026 23:18:40 +0000
Message-ID: <583373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583373
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> _«Diogenes»_, Aristippus said with a little smug smile, _«if you would learn to flatter the tyrant, you would not have to live on lentils»_ ([edit borrowed from](https://dotter8.wordpress.com/2025/07/12/aristippus-and-diogenes), but [also](https://historyofphilosophy.net/podcast/later-antiquity/hellenistic/cynics))

- Document the Team splitting as we have thoroughly discussed since early 2025[^failure][^weeklyFork0][^antitrust][^cudaTeamHomepage1][^cudaTeamHomepage2] and acknowledged with the competing Team on September 25th, 2026 during NixCon[^weeklyFork][^weeklyFork2][^gaetanLix][^gaetanLix2].

- Revert cuda part of https://github.com/NixOS/nixpkgs/pull/450864 to accommodate documentation, reflect GitHub Teams and nixos-homepage deviating from Nixpkgs Teams after https://github.com/NixOS/nixos-homepage/pull/2161, https://github.com/NixOS/steering-committee/pull/49, and https://github.com/NixOS/steering-committee/pull/48 (CC @philiptaron).

[^weeklyFork0]: https://web.archive.org/web/20261104171437/https://pad.lassul.us/s/6MHMYNh7R#2026-02-17 "Serge: If this doesn’t come through, plan to recommend terminating CUDA team as a formal entity"
[^gaetanLix]: https://mastodon.acm.org/@nobody/117351455890346268: "Gaétan is become Lix now. [...]  Lix was a _great_ thing for the broader CppNix and Nixpkgs"
[^gaetanLix2]: https://mastodon.acm.org/@nobody/117351503549941519 "to feel to the full extent the sheer absurd, the dreaminess, the transcendental quality of [...] literally having found himself walk in a matter of hours... the full path of the cat ears people"
[^weeklyFork]: https://web.archive.org/web/20261104171437/https://pad.lassul.us/s/6MHMYNh7R#2026-10-06 "Actionables: Serge: Nixos-org and landing page to reflect the fork"
[^weeklyFork2]: https://web.archive.org/web/20261104171437/https://pad.lassul.us/s/6MHMYNh7R#2026-10-13 "Actionables: Serge: [antitrust] give the (competing) Team more negotiating power. [...] TODO: nixos-org home page update, nixos-cuda-org update; figure out how we proceed with the github, repo, matrix, Signal post-fork. [...] SuomiCom [DataCenter] quote expired [after Foundation killing invoice]. [...]No margin left to buy replacement[s]."
[^cudaTeamHomepage1]: https://github.com/nixos-cuda/nixos-cuda.org/pull/4
[^cudaTeamHomepage2]: https://github.com/nixos-cuda/nixos-cuda.org/pull/6

This is a simple matter of setting the [public record](https://someonex.net/s/diffuse/#flaw) straight, and addressing the false allegations [laid out](https://someonex.net/s/diffuse/#genesis-of-nations) in https://github.com/NixOS/nixos-homepage/pull/2161, so that we can be sure to eventually learn from this multi-year experiment. That the Team would post something like that despite their and the Foundation's _oh-so-obvious_ conflicts of interests, and that the SC has so badly failed to correct them is deeply disappointing. Didn't expect this to become a matter for @NixOS/moderation.

**[Something beautiful has happened](https://www.reddit.com/r/DiscoElysium/comments/1pyv4zx/another_disco_elysium_graffiti_found_in_wroc%C5%82aw/), despite [our despair](https://mastodon.acm.org/@nobody/117351620455708682).** Let's stop making it ugly.

[^failure]: https://someonex.net/cuda/#failure
[^cuda]: https://someonex.net/cuda
[^antitrust]: https://github.com/NixOS/org/pull/298/changes "proposals/antitrust: init"

EDIT: One more serious discussion we'll have to have after the election is over, the unintended effect of https://github.com/NixOS/nixpkgs/pull/450864 (CC @wolfgangwalther @infinisil) was to create a false appearance of governance over team membership being transferred to the owners of the github org and reversing the flow of control (GitHub derive from Nixpkgs v. Nixpkgs derive from GitHub).

EDIT: If all of this makes you wonder whether consensus and consent are compatible with democracy and constitutionalism, the answer is: [_«by what right, then, [...] is there such a "nation"?»_](https://someonex.net/s/diffuse/#constitution-of-no-authority).

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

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

CC https://github.com/NixOS/org/pull/298
CC https://github.com/nixos-cuda/nixos-cuda.org/pull/4
CC https://github.com/nixos-cuda/nixos-cuda.org/pull/5
CC https://github.com/nixos-cuda/nixos-cuda.org/pull/6
CC https://github.com/nixos-cuda/nixos-cuda.org/pull/2
CC https://github.com/nixos-cuda/nixos-cuda.org/pull/1
CC https://github.com/nixos-cuda/infra/pull/176
CC https://github.com/nixos-cuda/infra/pull/173
CC https://github.com/nixos-cuda/infra/pull/172
CC https://github.com/nixos-cuda/infra/pull/171
CC https://github.com/nixos-cuda/infra/pull/177
CC https://github.com/nixos-cuda/infra/pull/158
CC https://github.com/nixos-cuda/infra/pull/3
CC https://github.com/nixos-cuda/infra/pull/150
CC https://github.com/nixos-cuda/infra/pull/168
CC https://github.com/nixos-cuda/infra/pull/167
CC https://github.com/nixos-cuda/infra/pull/1
CC https://github.com/nixos-cuda/infra/pull/2
CC https://github.com/nixos-cuda/infra/pull/74
CC https://github.com/nixos-cuda/infra/pull/77
CC https://github.com/nixos-cuda/infra/pull/79
CC https://github.com/NixOS/nixpkgs/pull/515928
CC https://github.com/NixOS/SC-election-2026/issues/32
CC https://github.com/NixOS/nixpkgs/pull/573890
CC https://github.com/NixOS/org/pull/270
CC https://github.com/NixOS/nixpkgs/pull/514587
CC https://github.com/NixOS/nixpkgs/pull/534657
CC https://github.com/NixOS/nixpkgs/pull/545711
CC https://github.com/NixOS/nixpkgs/pull/581542
CC https://github.com/NixOS/nixpkgs/pull/582093
CC https://github.com/NixOS/nixpkgs/pull/566358
CC https://github.com/NixOS/nixpkgs/pull/406605
CC https://github.com/NixOS/nixpkgs/pull/442691
CC https://github.com/NixOS/nixpkgs/pull/224358
CC https://github.com/NixOS/nixpkgs/pull/230805
CC https://github.com/NixOS/nixos-homepage/pull/1048/
CC https://github.com/NixOS/nixos-homepage/pull/2116
CC https://github.com/NixOS/nixos-homepage/pull/1903
CC https://github.com/NixOS/nixos-homepage/pull/1886
CC https://github.com/NixOS/nixos-homepage/pull/1846
CC https://github.com/NixOS/nixos-homepage/pull/1536
CC https://github.com/NixOS/SC-election-2026/issues/42
CC https://github.com/NixOS/SC-election-2026/issues/64
CC https://github.com/NixOS/SC-election-2026/issues/57
CC https://github.com/NixOS/SC-election-2026/issues/58
CC https://github.com/NixOS/SC-election-2026/issues/52
CC https://github.com/NixOS/SC-election-2026/issues/48
CC https://github.com/NixOS/SC-election-2026/issues/36
CC https://github.com/NixOS/SC-election-2026/issues/35
CC https://github.com/NixOS/SC-election-2026/issues/33
CC https://github.com/NixOS/SC-election-2026/issues/15
CC https://github.com/NixOS/SC-election-2026/issues/31
CC https://github.com/NixOS/nixpkgs/issues/567567
CC https://github.com/NixOS/nixpkgs/issues/567960
CC https://github.com/NixOS/nixpkgs/issues/584347

CC relevant votes

CC https://github.com/NixOS/steering-committee/pull/44
CC https://github.com/NixOS/steering-committee/pull/45
CC https://github.com/NixOS/steering-committee/pull/46
CC https://github.com/NixOS/steering-committee/pull/47
CC https://github.com/NixOS/steering-committee/pull/48
CC https://github.com/NixOS/steering-committee/pull/49
CC https://github.com/NixOS/steering-committee/pull/36 "rationale/sc granting a team ownership over codebase and technical direction"
CC https://github.com/NixOS/steering-committee/pull/22 "CUDA Funding Proposal", "Anthropic"
CC https://github.com/NixOS/steering-committee/pull/23 "grant proposal", "llm contributions"
CC https://github.com/NixOS/org/pull/211 "confidence v non-confidence votes"
CC https://github.com/NixOS/steering-committee/pull/25 "EU HORIZON"
CC https://github.com/NixOS/steering-committee/pull/24 "NixCon 2026 Sponsorships"
CC https://github.com/NixOS/steering-committee/pull/19 "Helsing"
CC https://github.com/NixOS/steering-committee/commit/03f3b5215866c55a1cc22c0cbfe96f82517c20da "llm contributions"
CC

Misc

CC https://github.com/NixOS/nixpkgs/pull/564277
CC https://github.com/ggml-org/llama.cpp/pull/31066
CC https://github.com/ggml-org/llama.cpp/pull/28521
CC https://github.com/ggml-org/llama.cpp/pull/22509
CC https://github.com/ggml-org/llama.cpp/pull/40
CC https://github.com/ggml-org/llama.cpp/pull/3202
CC https://github.com/ggml-org/llama.cpp/pull/4605
CC https://github.com/pytorch/pytorch/pull/202887
CC https://github.com/pytorch/pytorch/pull/104615
CC https://github.com/pytorch/pytorch/pull/104576
CC https://github.com/pytorch/pytorch/pull/104511
CC https://github.com/NixOS/nixpkgs
CC https://github.com/urban-prah/isaac-flake/issues/1
CC https://github.com/NixOS/org/pull/299
CC https://github.com/NixOS/org/pull/277
CC https://github.com/NixOS/org/pull/181

CC small selection of cuda-caused disruption

CC https://github.com/NixOS/nixpkgs/pull/561684
CC https://github.com/NixOS/nixpkgs/pull/456510
CC https://github.com/NixOS/nixpkgs/pull/437723
CC https://github.com/NixOS/nixpkgs/issues/504935
CC https://github.com/NixOS/nixpkgs/pull/406740
CC https://github.com/NixOS/nixpkgs/pull/406668
CC ttps://github.com/NixOS/nixpkgs/pull/240498
CC https://github.com/NixOS/nixpkgs/pull/405031
CC https://github.com/NixOS/nixpkgs/pull/406207
CC https://github.com/NixOS/nixpkgs/pull/406568
CC https://github.com/NixOS/nixpkgs/pull/425172
CC https://github.com/NixOS/nixpkgs/pull/414612
CC https://github.com/NixOS/nixpkgs/issues/282862
CC https://github.com/nix-community/infra/pull/2009
CC https://github.com/nix-community/infra/issues/2038
CC https://github.com/nix-community/infra/pull/1807#issuecomment-3300840686
CC https://github.com/nix-community/infra/pull/1978
CC https://github.com/NixOS/nixos-homepage/pull/2145

CC recent llm-centric developments

CC https://github.com/NixOS/nixpkgs/pull/584761
CC https://github.com/NixOS/nixpkgs/pull/585660
CC https://github.com/NixOS/nixpkgs/pull/573995
CC https://github.com/NixOS/nixpkgs/pull/545092
CC https://github.com/NixOS/nixpkgs/pull/533181
CC https://github.com/NixOS/nixpkgs/pull/532065
CC https://github.com/NixOS/nixpkgs/pull/515928
CC https://github.com/NixOS/nixpkgs/pull/454251
CC https://github.com/NixOS/nixpkgs/pull/583239
CC https://github.com/NixOS/nixpkgs/pull/582424
CC https://github.com/NixOS/nixpkgs/pull/580663
CC https://github.com/NixOS/nixpkgs/pull/583639
CC https://github.com/NixOS/nixpkgs/pull/581376
CC https://github.com/NixOS/nixpkgs/pull/578253
CC https://github.com/NixOS/nixpkgs/pull/578279
CC https://github.com/NixOS/nixpkgs/pull/578273
CC https://github.com/NixOS/nixpkgs/pull/578248
CC https://github.com/NixOS/nixpkgs/pull/578245
CC https://github.com/NixOS/nixpkgs/pull/578244
CC https://github.com/NixOS/nixpkgs/pull/578243
CC https://github.com/NixOS/nixpkgs/pull/578243
CC https://github.com/NixOS/nixpkgs/pull/575786
CC https://github.com/NixOS/nixpkgs/pull/565179
CC https://github.com/NixOS/nixpkgs/pull/538776
CC https://github.com/NixOS/nixpkgs/pull/563493

---
GitHub: https://github.com/NixOS/nixpkgs/pull/583373
base-commit: 05156d1651acede0de238d7e13f2b0fbd0b776f3
