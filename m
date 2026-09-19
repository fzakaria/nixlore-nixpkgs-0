From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] times-newer-roman: fix unstable version scheme
Date: Sat, 19 Sep 2026 00:52:01 +0000
Message-ID: <563210.r5253842269@nixpkgs.nixlore.dev>
In-Reply-To: <563210@nixpkgs.nixlore.dev>
References: <563210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563210#pullrequestreview-5253842269
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM! In font metadata you'll see `1.000;PS 001.000;hotconv 1.0.88;makeotf.lib2.5.64775` but it seems that 1.000 is just the default and has not really been used like a version number (eg. no FONTLOG or similar)

Reviewed-by: pancaek <pancaek@users.noreply.github.com>
