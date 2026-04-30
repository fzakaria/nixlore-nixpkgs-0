From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heroic-unwrapped: add aarch64-linux support
Date: Thu, 30 Apr 2026 14:17:50 +0000
Message-ID: <514739.r4205887392@nixpkgs.nixlore.dev>
In-Reply-To: <514739@nixpkgs.nixlore.dev>
References: <514739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514739#pullrequestreview-4205887392
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cannot test it myself. Is it intended for aarch64-linux users to use the unwrapped Heroic package instead of the wrapped one? I'm assuming `heroic` is not building due to it using `steam.buildRuntimeEnv`, which I don't think builds for aarch64-linux. I could be totally incorrect.

## `nixpkgs-review` result for [#514739](https://github.com/NixOS/nixpkgs/pull/514739)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 514739`
Commit: [`78d7e985cfec1cef494c7ebaec341c1620c1419e`](https://github.com/NixOS/nixpkgs/commit/78d7e985cfec1cef494c7ebaec341c1620c1419e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/78d7e985cfec1cef494c7ebaec341c1620c1419e..pull/514739/head))
Merge: [`56d61ac10d541f4ede8f0fa931ca5e1b05b3a784`](https://github.com/NixOS/nixpkgs/commit/56d61ac10d541f4ede8f0fa931ca5e1b05b3a784)

Logs: https://github.com/keenanweaver/nixpkgs-review-gha/actions/runs/25114003672

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- heroic
- heroic-unwrapped

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- heroic-unwrapped
