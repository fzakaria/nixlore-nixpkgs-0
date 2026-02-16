From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zlib: simplify arguments & explain --shared & --static
Date: Mon, 16 Feb 2026 10:33:17 +0000
Message-ID: <490608.c3907693350@nixpkgs.nixlore.dev>
In-Reply-To: <490608@nixpkgs.nixlore.dev>
References: <490608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490608#issuecomment-3907693350
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With the reduced scope we don't need to wait for #490616 and #490615 to merge this.

Right, I agree. I removed the commits of the other PRs (mentioned in the top comment) to reflect that.

> Though, it would be nice to wait for #490607 to avoid merge conflicts between `staging` and `staging-next`.

Indeed - definitly there will be merge conflicts, so I'm keeping this a draft.

> I've also noticed that `zlib` recently added `--disable-shared` as an alias to `--static` in [madler/zlib@09f8d2b](https://github.com/madler/zlib/commit/09f8d2b40e1b9ad99a3adc5ef598d2d14cb8e8a6) which makes the flag behavior much less confusing.

Thanks for the link!

> Diff looks ok, no relevant changes to the zlib outputs as far as I can tell.

What have you tested?
