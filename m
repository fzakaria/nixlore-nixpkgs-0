From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] river: rename to river-classic, 0.3.11 -> 0.3.12
Date: Tue, 21 Apr 2026 12:12:04 +0000
Message-ID: <438738.c4288413481@nixpkgs.nixlore.dev>
In-Reply-To: <438738@nixpkgs.nixlore.dev>
References: <438738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438738#issuecomment-4288413481
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The existing river module was never intended for use with river 0.4. My expectation was that WMs would ship their own modules and that river would be an implementation detail.

If there’s a compelling reason that river should be run standalone, instead of through a WMs module, then someone should add back a river module. As far as I’m concerned river and river-classic are two completely separate things and should be treated as such.
