From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limine: fix typo in module options (`streched` -> `stretched`)
Date: Sat, 08 Nov 2025 01:44:06 +0000
Message-ID: <459589.r3437021954@nixpkgs.nixlore.dev>
In-Reply-To: <459589@nixpkgs.nixlore.dev>
References: <459589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459589#pullrequestreview-3437021954
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

Although `"streched"` could technically be aliased to `"stretched"` with a custom warning message, the default error message should probably be fine, especially assuming the number of people using this value is relatively very low.

Reviewed-by: trueNAHO <trueNAHO@users.noreply.github.com>
