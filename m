From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] molequeue: fix build with cmake4
Date: Thu, 23 Oct 2025 10:50:54 +0000
Message-ID: <454688.r3369331183@nixpkgs.nixlore.dev>
In-Reply-To: <454688@nixpkgs.nixlore.dev>
References: <454688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454688#pullrequestreview-3369331183
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`substituteInPlace` is better here than the unmerged upstream [PR](https://github.com/OpenChemistry/molequeue/pull/37) (only bumps up to 3.5 and no upstream updates are expected soon).

Reviewed-by: markuskowa <markuskowa@users.noreply.github.com>
