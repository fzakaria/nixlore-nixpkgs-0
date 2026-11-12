From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci: warn about merge commits in pull requests
Date: Thu, 12 Nov 2026 02:23:59 +0000
Message-ID: <585847.c6812526482@nixpkgs.nixlore.dev>
In-Reply-To: <585847@nixpkgs.nixlore.dev>
References: <585847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585847#issuecomment-6812526482
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wouldn't this fit better running as part of the lint commits step (`ci/github-script/lint-commits.ts`, with some changes to `ci/github-script/get-pr-commit-details.ts`)?
