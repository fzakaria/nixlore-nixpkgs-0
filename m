From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tonearm: add auto-update script
Date: Thu, 14 May 2026 02:42:54 +0000
Message-ID: <518936.r4286883741@nixpkgs.nixlore.dev>
In-Reply-To: <518936@nixpkgs.nixlore.dev>
References: <518936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518936#pullrequestreview-4286883741
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Could we get this as a patch included?
https://codeberg.org/dergs/Tonearm/commit/2ba0b46ddb5377b9a121bd93a8357b895dce7480
Since this fixes a pretty important function. Also please follow the PR title convention with your commits, maybe using something like ``tonearm: v1.4.0 -> v1.4.1; add update script``?
Additionally, please add ``platforms`` into the meta and please use ``makeBinaryWrapper`` instead of makeWrapper if variable expansion is not required at runtime #172583.
Enabling ``__structuredAttrs = true;`` would be nice to see as well :).
