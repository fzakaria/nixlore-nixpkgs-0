From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] runme: 3.15.4 -> 3.16.1, adopted by 7karni
Date: Fri, 21 Nov 2025 02:52:27 +0000
Message-ID: <463360.r3490989318@nixpkgs.nixlore.dev>
In-Reply-To: <463360@nixpkgs.nixlore.dev>
References: <463360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463360#pullrequestreview-3490989318
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The actual changes LGTM, and I've tested basic functionality on x86_64-linux.

Two nits: per [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/19e62745ca33d75a23f50a7adfaf779124e57127/pkgs/README.md#commit-conventions) the first commit message title should be `runme: 3.15.4 -> 3.16.1` (without 'v's), and (mostly in my opinion, but also consistent with the last paragraph in that linked section) the PR title should contain the versions bumped (so something like `runme: 3.15.4 -> 3.16.1, adopted by 7karni`). This info makes browsing PRs easier.

Reviewed-by: mdaniels5757 <mdaniels5757@users.noreply.github.com>
