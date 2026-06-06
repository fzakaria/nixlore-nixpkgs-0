From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abseil-cpp: 20260107.1 -> 20260526.0
Date: Sat, 06 Jun 2026 21:20:37 +0000
Message-ID: <528855.r4443808002@nixpkgs.nixlore.dev>
In-Reply-To: <528855@nixpkgs.nixlore.dev>
References: <528855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528855#pullrequestreview-4443808002
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR!
One alternative approach is to start by adding the new version as its own package on `master`, then wait for it to propagate to `staging` (a few hours) and open a PR to update the alias here.
