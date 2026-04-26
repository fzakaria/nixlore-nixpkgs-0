From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg: 2.4.9 -> 2.5.19
Date: Sun, 26 Apr 2026 20:44:02 +0000
Message-ID: <435641.c4322959194@nixpkgs.nixlore.dev>
In-Reply-To: <435641@nixpkgs.nixlore.dev>
References: <435641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435641#issuecomment-4322959194
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We won’t want to adopt it in Nixpkgs without the FreePG patches, because that will split the ecosystem because of GnuPG upstream’s unfortunate decisions. If the unstable FreePG patches apply sufficiently to 2.5, we could offer it just for users, but it would be inherently somewhat of a moving target until FreePG themselves consider the patch set stable for that version.
