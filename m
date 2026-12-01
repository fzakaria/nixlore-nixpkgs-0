From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magic-vlsi: 8.3.703 -> 8.3.709
Date: Tue, 01 Dec 2026 08:10:35 +0000
Message-ID: <594606.c7304972738@nixpkgs.nixlore.dev>
In-Reply-To: <594606@nixpkgs.nixlore.dev>
References: <594606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594606#issuecomment-7304972738
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi!

> So we haven't been able to actually test librelane against the new magic yet. Wanted to check with you: is this ciel/click thing a known issue, and what's the best way to verify librelane works with 8.3.709?

I think it's
https://github.com/NixOS/nixpkgs/pull/592185 (merged now)
and
https://github.com/NixOS/nixpkgs/pull/592082 (waiting for that one).

You can a local build with these two, if it builds and works, just tell nixbot to merge, I guess.

Thanks,
Andreas
