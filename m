From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sc-controller: 0.7.2 -> 0.7.6
Date: Sun, 15 Nov 2026 10:33:28 +0000
Message-ID: <581441.c6893039032@nixpkgs.nixlore.dev>
In-Reply-To: <581441@nixpkgs.nixlore.dev>
References: <581441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581441#issuecomment-6893039032
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bisected it to https://github.com/C0rn3j/sc-controller/commit/3727f644c7072e1c0efa7a9fd36e7470e5238bf7, which is present since 0.7.1. So it's not directly our fault, but it's exposing the wrapper name. Anyway, it's not that big of a deal.
