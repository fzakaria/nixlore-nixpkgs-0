From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] headplane: 0.6.1 -> 0.6.2
Date: Sat, 09 May 2026 10:47:23 +0000
Message-ID: <515299.r4257624544@nixpkgs.nixlore.dev>
In-Reply-To: <515299@nixpkgs.nixlore.dev>
References: <515299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515299#pullrequestreview-4257624544
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Option updates are AFAICT correct and aligned with upstream release. NixOS test is reasonable and runs successfully on `x86_64-linux`.

Minor nits (optional):
 
1. `cache_ttl` seems to still be in the `0.6.2` agent schema
2. The login test doesn't validate the cookie so it really tests that the admin login is reachable
3. Since `26.05` hasn't been released yet you could move `headplane-agent` out of `pkgs/by-name`

Reviewed-by: edwtjo <edwtjo@users.noreply.github.com>
