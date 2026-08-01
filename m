From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gnome: 50.2 -> 50.3
Date: Sat, 01 Aug 2026 13:20:23 +0000
Message-ID: <543345.r4834724900@nixpkgs.nixlore.dev>
In-Reply-To: <543345@nixpkgs.nixlore.dev>
References: <543345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543345#pullrequestreview-4834724900
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM!

I noticed one backport was missing (for gssdp_1_6) and opened a PR for that:
https://github.com/NixOS/nixpkgs/pull/548085

As an aside, I'm a bit confused, why is `glibmm_2_68` on 2.88.x and `glibmm` on 2.66.8? That's pretty confusing, we should probably clean that up? Or does anybody know of a specific reason it's kept like this? Same for `pangomm` / `pangomm_2_48`?
I can forsee the same issue with `gexiv2` / `gexiv2_0_16` eventually. Shouldn't we keep the newest version of a package without a version suffix and then keep them separate for older versions? Or is the way it's done right now just how it's supposed to be done?

Reviewed-by: theCapypara <theCapypara@users.noreply.github.com>
