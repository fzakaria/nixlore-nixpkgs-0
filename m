From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nh: fix nh on 26.05
Date: Mon, 23 Nov 2026 08:58:23 +0000
Message-ID: <592022.r6018845278@nixpkgs.nixlore.dev>
In-Reply-To: <592022@nixpkgs.nixlore.dev>
References: <592022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592022#pullrequestreview-6018845278
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I don't think this makes sense to upstream. `nh` 4.5.0 was _not_ backported, so no users on 26.05 are hitting this, *except* if you run 26.05 with *some* software from `nixos-unstable`. Sure, this might happen, but it's definitely not common enough to warrant this patch. Patching nh for this when 26.11 is due to be released in just a few weeks is not the proper way of resolving this fwiw.
