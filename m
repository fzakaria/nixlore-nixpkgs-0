From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: replace `map (x: x.attr)` with `catAttrs`
Date: Tue, 11 Aug 2026 11:51:00 +0000
Message-ID: <551152.c5252771364@nixpkgs.nixlore.dev>
In-Reply-To: <551152@nixpkgs.nixlore.dev>
References: <551152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551152#issuecomment-5252771364
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure, probably too detailed for the vast majority of cases.
I think a bunch of the detailed stats only really matter when you're working on the evaluator.
It'd be more helpful if we could assign a weight to those detailed stats, for an estimate of the resources used.
However, the assumption that all cost centers are covered will still be wrong.
At least with allocation stats we get pretty close to a "complete" picture, but I don't think the same could be said about time, unless we get native profilers involved.
