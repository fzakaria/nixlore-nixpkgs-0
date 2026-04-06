From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] glibc: 2.42 -> 2.43
Date: Mon, 06 Apr 2026 19:55:55 +0000
Message-ID: <502924.c4194654335@nixpkgs.nixlore.dev>
In-Reply-To: <502924@nixpkgs.nixlore.dev>
References: <502924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502924#issuecomment-4194654335
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Repeating what I said in the Staging matrix channel about sending this for 26.05:

> NACK from me: this is a glibc release that has notable changes in its C headers meaning it will take a while until projects catch up, whenever this happened for the past few releases, it took me several rounds to get the amoutn of regressions down to a reasonable number. So far we have 1400 new fails on x86_64 (compared to current staging-next - I'm aware that the comparison isn't perfect since the glibc 2.43 branch isn't based of last staging-next, this is a rough estimate, but it's the only somewhat reasonable data point I have right now) with 40% of x86_64 built only. On that base I'd not merge it.
>
> I know it's a bummer for Philip Taron (UTC-8) who wanted to see clang build support land, but I oppose rushing an update of such a core library (and honestly, minor glibc releases are rather major releases given the work I had to put into them in the past 6.5 years).
