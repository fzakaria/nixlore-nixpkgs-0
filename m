From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libjxl: 0.12.0 -> 0.13.0
Date: Wed, 11 Nov 2026 22:25:20 +0000
Message-ID: <586745.r5866103754@nixpkgs.nixlore.dev>
In-Reply-To: <586745@nixpkgs.nixlore.dev>
References: <586745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586745#pullrequestreview-5866103754
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Upstream changelog looks good.

Lots of security issues fixed, probably a good idea to have this in `staging` as soon as possible.

I built `gimp` on this PR and checked that it can save `.jxl` files, and older GIMPs can open them.

Merging.

Reviewed-by: nh2 <nh2@users.noreply.github.com>
