From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] ci: module maintainer review requests; nixos/modules: init `meta.teams`
Date: Sat, 07 Feb 2026 17:10:52 +0000
Message-ID: <488014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488014
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [!note]
> This PR was reverted, but then reapplied in https://github.com/NixOS/nixpkgs/pull/499596

Request reviews from module maintainers when the module changes! Also support for `meta.teams` :)

Closes https://github.com/NixOS/nixpkgs/issues/454385
Effectively closes https://github.com/NixOS/nixpkgs/pull/413097
Relates to https://github.com/NixOS/nixpkgs/issues/447514
Relates to https://github.com/NixOS/nixpkgs/pull/394797

Requested by @mweinelt on Matrix ;)

## Things done
- [x] Tested locally with https://github.com/NixOS/nixpkgs/pull/487733
- [x] Confirmed that CI will ensure `meta.*` to be valid: https://github.com/NixOS/nixpkgs/blob/99928de252e875e7be0ed5fbc8de5116e3b2d453/.github/workflows/eval.yml#L465

---
GitHub: https://github.com/NixOS/nixpkgs/pull/488014
base-commit: 563bfc7b1d0eddb6a75f8d0abc73a1d9f37f6857
