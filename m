From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: fix overflowing `fromHexString` tests and example
Date: Sat, 16 Aug 2025 11:31:03 +0000
Message-ID: <433710.r3125819048@nixpkgs.nixlore.dev>
In-Reply-To: <433710@nixpkgs.nixlore.dev>
References: <433710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433710#pullrequestreview-3125819048
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Seems lgtm to me. 

Negative numbers such as `0x-8` would need support in nix ideally.

A possible workaround until then could be to detect and strip the negative sign, then apply it afterwards to the result.

We could handle this, now and remove it once it is fixed in nix. I'll leave this up to you, since this is not really related to the fix done in this PR.
Otherwise i'd merge as is.

Reviewed-by: hsjobeki <hsjobeki@users.noreply.github.com>
