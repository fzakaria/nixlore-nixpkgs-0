From: "douzebis" <douzebis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pybase91: init at 0.3.2
Date: Fri, 16 Oct 2026 06:00:41 +0000
Message-ID: <504526.c6209164947@nixpkgs.nixlore.dev>
In-Reply-To: <504526@nixpkgs.nixlore.dev>
References: <504526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504526#issuecomment-6209164947
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Sigmanificient, thank you again for your reviews here in March: you approved this PR twice (March 31 and April 1), but it was never merged.

The PR is now updated in place:

- it takes `version`, `src` and `cargoDeps` from `base91`: no second fetch or vendor hash, and one `nix-update base91` moves both packages;
- the check phase runs the package's Python tests, and since no package depends on it yet, `passthru.tests.matches-cli` checks that it encodes exactly like the `base91` command;
- `meta.license` is MIT, as upstream declares (it wrongly listed BSD-3-Clause too).

Your approvals were on the old revision. Could you take another look, and merge it if it looks good?
