From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.uvloop: skip flakey test_cancel_post_init
Date: Sun, 28 Dec 2025 09:32:59 +0000
Message-ID: <473859.c3694604085@nixpkgs.nixlore.dev>
In-Reply-To: <473859@nixpkgs.nixlore.dev>
References: <473859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473859#issuecomment-3694604085
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that uvloop still appears broken on darwin and py314 I think we should guard the rebuilds around that and merge.

Thanks for reporting this upstream.

Edit: Prepared in https://github.com/NixOS/nixpkgs/pull/474758
