From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave, brave-origin: drop
Date: Sat, 07 Nov 2026 15:27:40 +0000
Message-ID: <582838.c6708992938@nixpkgs.nixlore.dev>
In-Reply-To: <582838@nixpkgs.nixlore.dev>
References: <582838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582838#issuecomment-6708992938
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some data here:

1. As far as I can tell, over the past year, the p90 lag of Brave releases merge in nixpkgs was ~1.25 days (max: 3.33 days), higher over the last 3 years (esp. in 2024).
2. Brave itself lag 1 day in median wrt to Chromium's engine.
3. There are in-the-wild exploited CVEs where Brave updates lags significantly more than, let's say Chromium, e.g. CVE-2026-85046 had a lag of 3 days where chromium updates were done the same day. Take CVE-2026-5281, 2 days of lag where again 0 for chromium updates. This doesn't say that chromium doesn't lag, but its lag is either 0 day or 1 day in these circumstances.

It seems that most of the committers involved into merging Brave were @LeSuisse (21 PRs) and @SuperSandro2000 (10 PRs) over 54 PRs.

1. It does not support that Brave was slow on security updates.
2. It does support the structural argument that nothing guaranteed that anyone looked.

It seems that a simple path forward is to open a revert, put @herbetom and @adamcstephens as reviewers and have a committer convince them to merge it, whether it is because you found a committer who want to maintain alongside. @bachp seems to have volunteered to do it, there's no reason to continue fighting here. Locking.
