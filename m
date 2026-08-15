From: "zh4ngx" <zh4ngx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beeper: 4.3.0 -> 4.3.20, harden update disabling
Date: Sat, 15 Aug 2026 00:25:52 +0000
Message-ID: <550954.c5299485829@nixpkgs.nixlore.dev>
In-Reply-To: <550954@nixpkgs.nixlore.dev>
References: <550954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550954#issuecomment-5299485829
X-GitHub-Login: zh4ngx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note: regardless of your changes, in Settings > About, I always see "A newer Beeper version is available" + "Download update" button even though I'm on the latest release, "View changelogs" link doesn't show a newer changelog. I'm not sure if it's an upstream bug or a packaging one.

So depending on when you check, sometimes the changelog hasn't been updated even though there's a new version. Thanks for taking a look! I'll be on the lookout for cases where there's truly no new version (there was an even newer version out a few days ago) but that button still shows. Since we removed the styilng, it would likely be an upstream bug.
