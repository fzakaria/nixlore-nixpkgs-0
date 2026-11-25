From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: do not allow lossy silent downgrades
Date: Wed, 25 Nov 2026 21:14:09 +0000
Message-ID: <550497.r6065071565@nixpkgs.nixlore.dev>
In-Reply-To: <550497@nixpkgs.nixlore.dev>
References: <550497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550497#pullrequestreview-6065071565
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

We initially set it because firefox was complaining about every minor version update. It was later fixed to only complain about a major version difference: https://bugzilla.mozilla.org/show_bug.cgi?id=1588113 (since firefox 77.0) but we never reverted it.

I think it's a good change, and I think we could even live without a knob for the unsafe behavior.

Reviewed-by: booxter <booxter@users.noreply.github.com>
