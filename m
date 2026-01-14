From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecryptfs: drop
Date: Wed, 14 Jan 2026 08:55:36 +0000
Message-ID: <479934.r3659577816@nixpkgs.nixlore.dev>
In-Reply-To: <479934@nixpkgs.nixlore.dev>
References: <479934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479934#pullrequestreview-3659577816
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

also lgtm, aarch64-linux nixostest failure seems weird, test timed out

You have to add `EXTRA_NIX_CONFIG` over at your repo's https://github.com/phanirithvij/nixpkgs-review-gha/settings/variables/actions with a value of `system-features = nixos-test benchmark big-parallel kvm uid-range` to fix the aarch64-linux issues

Reviewed-by: phanirithvij <phanirithvij@users.noreply.github.com>
