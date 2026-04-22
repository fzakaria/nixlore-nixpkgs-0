From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-llvm: disable __structuredAttrs on symlinkJoin
Date: Wed, 22 Apr 2026 22:01:26 +0000
Message-ID: <511852.c4300234648@nixpkgs.nixlore.dev>
In-Reply-To: <511852@nixpkgs.nixlore.dev>
References: <511852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511852#issuecomment-4300234648
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to fix the CI failure:

> - Attribute `pkgs.intel-llvm` previously evaluated with `__structuredAttrs = true`, but now evaluates with `__structuredAttrs = false`.
>   Please re-enable `__structuredAttrs = true;` in pkgs/by-name/in/intel-llvm/package.nix.

EDIT: Ignore, I should have read the PR description first.
