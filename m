From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perl: CVE-2026-12087
Date: Mon, 14 Sep 2026 17:16:12 +0000
Message-ID: <563113.c5667844638@nixpkgs.nixlore.dev>
In-Reply-To: <563113@nixpkgs.nixlore.dev>
References: <563113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563113#issuecomment-5667844638
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi there, I unfortunately don't have time to look at the backport for v26.05. It shouldn't be that hard to do, so feel free if you have the time.

I haven't looked at the reason for why the PR backport failed, but I think 7b1e682245c0c05aae0541b1697b472c7f74d578 should backport cleanly. And the 5.42.0 -> 5.42.3 bump should itself not cause any compat regressions.
