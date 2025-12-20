From: "ameertaweel" <ameertaweel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davis: 5.2.0 -> 5.3.0
Date: Sat, 20 Dec 2025 19:23:54 +0000
Message-ID: <457476.c3678052145@nixpkgs.nixlore.dev>
In-Reply-To: <457476@nixpkgs.nixlore.dev>
References: <457476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457476#issuecomment-3678052145
X-GitHub-Login: ameertaweel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Henry-Hiles 

Interesting. I can reproduce the issue on my end as well. There are two things I don't understand:

**First:**

I'm sure the hash *was* correct when I created the PR. How did the hash change? I suspected that it's due to removing the PHP 8.3 pin. I pinned it back to PHP 8.3 and still got the same hash mismatch. Other changes to the PR were only documentation changes. Does the PHP ecosystem have reproducibility issues (I'm unfamiliar with PHP)?

I can create a PR fixing the hash, but I would really like to know how the cause of this issue in the first place.

**Second:**

How did CI pass?
