From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] maintainers: drop offline
Date: Sun, 25 Jan 2026 01:16:15 +0000
Message-ID: <483520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483520
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Proposing to drop offlinehacker as maintainer according to the maintainer guidelines in https://github.com/NixOS/nixpkgs/tree/master/maintainers#losing-maintainer-status.

As far as i can tell their last activity within nixpkgs has happened around the start of 2022 (Source: [commenter](https://github.com/NixOS/nixpkgs/pulls?q=commenter%3Aofflinehacker), [reviewed-by](https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+reviewed-by%3Aofflinehacker)).

Since then, more then 1400 review requests have accumulated ([Source](https://github.com/NixOS/nixpkgs/pulls?q=review-requested%3Aofflinehacker+created%3A%3E2022-01-13+)).

---
They also are part of the kubernetes github team:
https://github.com/NixOS/nixpkgs/blob/6807dd5431774f4883448352c27d0d4ab6c5174f/maintainers/github-teams.json#L506-L511
It would probably make sense to remove them there too?

---

@offlinehacker Thanks for your work. It's of course always possible to come back later if there is interest again. :)

## Things done

- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/483520
base-commit: d2e55892626954a846bcc078f1f463c9429c3828
