From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv: backport upstream fix for reproducible builds
Date: Sat, 06 Dec 2025 11:15:34 +0000
Message-ID: <463382.r3547418162@nixpkgs.nixlore.dev>
In-Reply-To: <463382@nixpkgs.nixlore.dev>
References: <463382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463382#pullrequestreview-3547418162
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks!

Confirmed that this at least builds on top of `master` and that the resulting `libopencv_core.so.4.12.0` doesn't contain the host system version anymore.

Reviewed-by: thunze <thunze@users.noreply.github.com>
