From: "chrjabs" <chrjabs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: 2025.20260202 -> 2025-final
Date: Tue, 10 Mar 2026 19:14:31 +0000
Message-ID: <495954.c4033821451@nixpkgs.nixlore.dev>
In-Reply-To: <495954@nixpkgs.nixlore.dev>
References: <495954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495954#issuecomment-4033821451
X-GitHub-Login: chrjabs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This pr could target master directly cause it has less than 500 rebuilds

Strictly speaking, yes. However, last time I did that, I broke some builds because the number of rebuilds is still too high to reasonably run in review, which is why I opened the last update PR (#479358) against staging, which is currently still in staging-next. So converting this to target staging is probably just gonna cause conflicts down the line with #497493.
If for the future we won't texlive updates directly against master, I'll keep that in mind in case I open another update PR in the future (which is likely since I'm looking into LaTeX accessibility, which often requires the most-recent LaTeX releases).
