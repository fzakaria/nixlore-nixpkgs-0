From: "andrewzah" <andrewzah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: add AGENTS.md and symlink CLAUDE.md
Date: Fri, 17 Jul 2026 14:07:06 +0000
Message-ID: <534657.c5004111860@nixpkgs.nixlore.dev>
In-Reply-To: <534657@nixpkgs.nixlore.dev>
References: <534657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534657#issuecomment-5004111860
X-GitHub-Login: andrewzah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If the AI labeling idea is accepted, I would also propose implementing some CI functionality (maybe also in the bot?) to ensure that people at least follow the PR template, as I have noticed **a handful of PRs done by AI** recently that just ignore the template. - @HigherOrderLogic 

If only there were like, a file or something, that integrates with the programs driving these PRs. It could not only assist with this but automatically disclose the contribution too, make the life of maintainers easier, work with the new `llm-assisted` tag, and spare the mental health of reviewers who don't want to view LLM-assisted PRs. But alas, that'd be *signaling*, which is frowned upon. We couldn't support nixpkgs doing that. (edit: if it's not clear, I'm talking about addressing the problem at the *source* (with an agents.md), not CI, which is downstream of the problem.)

The existence of these things definitely do not Signal anything:

* The U.S. Military Industrial Complex, ICE/DHS, and AI (repos, infra, and discussion hosted on Github, owned by Microsoft)
* The U.S. Military Industrial Complex, ICE/DHS, and AI - Amazon (infrastructure for nix [like cache.nixos.org and releases.nixos.org](https://discourse.nixos.org/t/2025-s3-sponsorship-more-resources-for-a-sustainable-nix/67019))
* AI - discourse.nixos.org is hosted by [Flying Circus](https://flyingcircus.io/en/ai), part of the [German AI Association](https://www.inovex.de/en/about-us/communities/german-ai-association/)
* AI - the plethora of AI/LLM tools packaged directly in nixpkgs, e.g. [codex](https://github.com/NixOS/nixpkgs/blob/nixos-26.05/pkgs/by-name/co/codex/package.nix), [aichat](https://github.com/NixOS/nixpkgs/blob/nixos-26.05/pkgs/by-name/ai/aichat/package.nix), etc
* Various ongoing sponsors:
  * AI - [Mercury](https://mercury.com/command) (donated $46,791.95 USD [on opencollective](https://opencollective.com/bankmercury#category-CONTRIBUTIONS))
  * AI - [Intrinsic](https://www.intrinsic.ventures/service/service) (donated $36,686.31 USD [on opencollective](https://opencollective.com/intrinsic))
  * AI - [DBC D1G1TAL](https://dbcdigital.dk/vores-dna/ai/) (donated 160,887.34 DKK on [opencollective](https://opencollective.com/dbc))
  * AI - [Platonic.systems](https://platonic.systems/mcp-consulting/) (donated $6,883.22 USD [on opencollective](https://opencollective.com/platonicsystems), also works with Anduril)
* also other lapsed sponsors like  [Channable](https://www.channable.com/products/product-feed-management-tool) (donated €4,612.39 EUR on [opencollective](https://opencollective.com/channable)
* nonfree/proprietary software - [claude-code](https://github.com/NixOS/nixpkgs/blob/nixos-26.05/pkgs/by-name/cl/claude-code/package.nix),
  * ```
    ~/opt/nixpkgs master ❯ rg -i "license = lib.licenses.unfree" | wc -l
    967
    ```                                                                                                              
* Far Right U.S. Politics & The U.S. Military Industrial Complex - ([grok-cli](https://github.com/NixOS/nixpkgs/blob/nixos-26.05/pkgs/by-name/gr/grok-cli/package.nix#L35))
* Investment Firms - PDT Partners (donated $6,170.94 USD [on opencollective](https://opencollective.com/pdt-partners)) (I figured I should mention my own personal dislikes, just in case)

No, *this* is the line. 

---

Considering only ~312 PRs have the llm-assisted disclosure currently, I think we should close this PR and continue to support AI (just, you know, *less prominently*) and move onto bikeshedding another PR.

edit2: I am specifically only talking about an AGENTS.md. I do not support a CLAUDE.md or other vendor-specific file.
edit3: slight wording
edit4: slight wording to appease nitpicking
