From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groff: Add patch addressing performance regression
Date: Wed, 29 Apr 2026 19:33:47 +0000
Message-ID: <514498.r4200123056@nixpkgs.nixlore.dev>
In-Reply-To: <514498@nixpkgs.nixlore.dev>
References: <514498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514498#pullrequestreview-4200123056
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This is still much slower than groff 1.23, but it is definitely better. So I am approving.

My issue with this patch is that this doesn't really solve the problem, rendering is still slow, and I think the tendency for NixOS manual is getting even bigger, not smaller.

So I still think in some way we need to try to get back whatever strategy groff 1.23 was using back, because it seems to me that it was using some kind of paginated strategy instead of trying to render the whole page that is happening now.

Reviewed-by: thiagokokada <thiagokokada@users.noreply.github.com>
