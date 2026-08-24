From: "peterwaller-arm" <peterwaller-arm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] llvmPackages.*: enable strict Deps, enable structuredAttrs
Date: Mon, 24 Aug 2026 13:01:56 +0000
Message-ID: <553112.c5395562204@nixpkgs.nixlore.dev>
In-Reply-To: <553112@nixpkgs.nixlore.dev>
References: <553112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553112#issuecomment-5395562204
X-GitHub-Login: peterwaller-arm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you. I better understand and support this change. I would like to do my own nixpkgs-review on it for aarch64 but otherwise you have my approval.

Some other references:
- #178468 — Explains why strictDeps matters: correct build/host dependency separation and cross-compilation readiness.
- #205690 — Tracks the broader work needed before __structuredAttrs can be safely enabled widely.
- #237216 — Covers safer substitutions, relevant because structured attributes expose reliance on silently missing environment variables.
