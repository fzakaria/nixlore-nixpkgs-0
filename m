From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] canaille: 0.2.7 -> 0.3.6
Date: Tue, 15 Sep 2026 11:50:11 +0000
Message-ID: <534234.c5679681806@nixpkgs.nixlore.dev>
In-Reply-To: <534234@nixpkgs.nixlore.dev>
References: <534234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534234#issuecomment-5679681806
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ready for review again! I realised that I could just override wtforms for now, so no need to wait for the stable release.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 534234`
Commit: `8cfe9ac1ad42c30214fa6e2b44b449bf1f49827f`

---
### `aarch64-linux`

  ⏩ 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  ✅ 6 packages built:

- canaille
- python314Packages.flask-dramatiq
- python314Packages.periodiq
- python313Packages.periodiq
- python313Packages.flask-dramatiq
- fittrackee
