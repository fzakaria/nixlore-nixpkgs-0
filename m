From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] replaceVarsWith: enable strictDeps, enable structuredAttrs
Date: Fri, 21 Aug 2026 11:56:25 +0000
Message-ID: <552709.c5369504863@nixpkgs.nixlore.dev>
In-Reply-To: <552709@nixpkgs.nixlore.dev>
References: <552709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552709#issuecomment-5369504863
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 552709 --package tests.replaceVars`
Commit: `0ab9b043f6e9c455294ce7316ad2241353acae6d`

---
### `x86_64-linux`

  :white_check_mark: 14 packages built:

- tests.replaceVars.replaceVars.fails-in-build-phase
- tests.replaceVars.replaceVars.fails-in-check-phase
- tests.replaceVars.replaceVars.fails-in-check-phase-with-bad-exemption
- tests.replaceVars.replaceVars.fails-in-check-phase-with-exemption
- tests.replaceVars.replaceVars.fails-on-directory
- tests.replaceVars.replaceVars.succeeds
- tests.replaceVars.replaceVars.succeeds-with-exemption
- tests.replaceVars.replaceVarsWith.fails-in-build-phase
- tests.replaceVars.replaceVarsWith.fails-in-check-phase
- tests.replaceVars.replaceVarsWith.fails-in-check-phase-with-bad-exemption
- tests.replaceVars.replaceVarsWith.fails-in-check-phase-with-exemption
- tests.replaceVars.replaceVarsWith.fails-on-directory
- tests.replaceVars.replaceVarsWith.succeeds
- tests.replaceVars.replaceVarsWith.succeeds-with-exemption

Casual 1300 rebuilds because `replaceVarsWith` also is used on the path to `diffoscope` to run the tests - so it got more exercise than just the tests themselves.
