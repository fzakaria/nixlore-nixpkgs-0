From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veloren: 0.16.0 -> 0.17.0
Date: Wed, 30 Jul 2025 17:14:22 +0000
Message-ID: <429008.c3137194142@nixpkgs.nixlore.dev>
In-Reply-To: <429008@nixpkgs.nixlore.dev>
References: <429008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429008#issuecomment-3137194142
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to bisect the upstream repository and wade though 50k lines worth of diffs (full of unrelated cosmetic changes and crappy commit messages) but I figured how to fix the ICE.

I very briefly tested the single-player game and seems to work.
