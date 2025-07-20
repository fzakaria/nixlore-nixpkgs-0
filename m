From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/github-script/labels: limit cutoff to max 1 day
Date: Sun, 20 Jul 2025 22:19:13 +0000
Message-ID: <426946.r3036197517@nixpkgs.nixlore.dev>
In-Reply-To: <426946@nixpkgs.nixlore.dev>
References: <426946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426946#pullrequestreview-3036197517
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I find myself quite ambivalent about this change. On the one hand, it's a nice defense-in-depth sort of thing. On the other, we only detected it because it produced a rate limit error: how many other instances are there where it didn't do so? What are we not understanding about the `created_at` field that due to this change we never will?

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
