From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brave{,-origin}: fix libraries Chromium loads at runtime
Date: Mon, 05 Oct 2026 22:50:42 +0000
Message-ID: <569716.r5421610256@nixpkgs.nixlore.dev>
In-Reply-To: <569716@nixpkgs.nixlore.dev>
References: <569716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569716#pullrequestreview-5421610256
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I read the code changes. No objections.

The three new dependencies are something that the chromium package already depends on, so seem logical.

I built from this branch, and also tried cherry-picking the changes onto master branch to get the newer brave version. Works fine. The hardware reported in `brave://gpu` after the changes seems more accurate, and more closely matches what chromium reports.

For whatever reason, I don't get a performance change with the patches, even when benchmarking. Maybe the current problems are hardware-specific. For me, both before and after the patch roughly matches chromium's performance.

Did not test speechd.

Reviewed-by: buckley310 <buckley310@users.noreply.github.com>
