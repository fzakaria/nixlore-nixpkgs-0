From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] openocd-rp2040: move override to pkgs/by-name
Date: Fri, 19 Jun 2026 18:36:50 +0000
Message-ID: <533345.r4534723955@nixpkgs.nixlore.dev>
In-Reply-To: <533345@nixpkgs.nixlore.dev>
References: <533345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533345#pullrequestreview-4534723955
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Why is a "move to pkgs/by-name" commit changing the expression (here meta/maintainers/finalAttrs)? I prefer it to keep these type of commits without _any_ side-effects. But ok, this is a backport, so I'll allow it.

Reviewed-by: bjornfor <bjornfor@users.noreply.github.com>
