From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Modular services tracking
Date: Thu, 24 Jul 2025 14:45:32 +0000
Message-ID: <428084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428084
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tracking issue for Modular Services.

- [Kanban Board](https://github.com/orgs/NixOS/projects/116)
- [Docs as of `nixos-unstable`](https://nixos.org/manual/nixos/unstable/#modular-services)
- [Initial PR](https://github.com/NixOS/nixpkgs/pull/372170)

> [!TIP]
> Modular services is in development: sync up async, ask questions etc on [#modular-services on the NixOS Matrix](https://matrix.to/#/#modular-services:nixos.org)

We mostly use the label board for tracking now. Click to unfold status as of early 2026. This issue and thread are still useful for links to external projects and for some communication.
Known issues:

- [ ] docs generation for importable modules ~~(assigned: @roberth @mightyiam)~~
  - [x] https://github.com/NixOS/nixpkgs/pull/430876
    - [ ] improve, https://github.com/NixOS/nixpkgs/issues/432550
  - [ ] something more structured, at least for the manual
  - [ ] make search.nixos.org backend responsible for combining the NixOS and service option sets as it sees fit
- [ ] reloadTriggers
- [ ] environment variables https://github.com/NixOS/nixpkgs/pull/518860

Next steps. Can be reordered as needed.

- [x] 1. Make initial implementation #372170 available for contributors
- [ ] 2. Equip modular services with functionality to support more kinds of services (i.e. so that more projects run well on it)
- [ ] 3. Integration into e.g. nix-darwin, arion, devenv?
- [ ] 4. Use modular service to implement traditional service and distill instructions
- [ ] 5. Evaluate state of affairs
- [ ] 6. nix.dev docs
- [ ] 7. Discourse post

Other TODOs:
- [ ] systemd user unit support
- [ ] try combine with https://github.com/NixOS/nixpkgs/pull/432529

---
GitHub: https://github.com/NixOS/nixpkgs/issues/428084
