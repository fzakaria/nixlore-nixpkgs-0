From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust platform: cross-compilation correct libs for build platform linking
Date: Mon, 23 Nov 2026 23:56:36 +0000
Message-ID: <592304.r6031433003@nixpkgs.nixlore.dev>
In-Reply-To: <592304@nixpkgs.nixlore.dev>
References: <592304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592304#pullrequestreview-6031433003
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me, I've already run into a couple cases where I need to define HOST_PKG_CONFIG to get cross-compilation to work (e.g. with the sqlx-macros crate), and I agree that this is better handled by the rust machinery itself if possible.

I think the next staging-next iteration will not be part of 26.11, so I think we should backport this to 26.11 if it doesn't cause fallout.

Reviewed-by: r-burns <r-burns@users.noreply.github.com>
