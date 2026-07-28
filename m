From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-datauri: rename from datauri; fix pname
Date: Tue, 28 Jul 2026 13:38:24 +0000
Message-ID: <546693.c5104875522@nixpkgs.nixlore.dev>
In-Reply-To: <546693@nixpkgs.nixlore.dev>
References: <546693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546693#issuecomment-5104875522
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 546693`
Commit: `08794812515db17358ef24cc656bd153298a2cd9`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- strictdoc

  :white_check_mark: 2 packages built:

- python313Packages.python-datauri
- python314Packages.python-datauri

---

`strictdoc` fails because of dependencies on https://github.com/NixOS/nixpkgs/pull/546689.
I checked that strictdoc if both PRs are in the same branch.
