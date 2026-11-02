From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gojq: 0.12.19 -> 0.12.20
Date: Mon, 02 Nov 2026 16:54:50 +0000
Message-ID: <581783.r5740143332@nixpkgs.nixlore.dev>
In-Reply-To: <581783@nixpkgs.nixlore.dev>
References: <581783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581783#pullrequestreview-5740143332
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. src hash matches (rebuilt v0.12.20 from git, same sha256), vendorHash is right, builds on x86_64-linux and the install check passes. ran it: delpaths with overlapping paths, split on empty string and --argjson with two values now behave as the changelog says. mostly jq-compat fixes, no new flags or deps.

Reviewed-by: kamadorueda <kamadorueda@users.noreply.github.com>
