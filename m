From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gftools: 0.10.7 -> 0.10.8
Date: Mon, 09 Nov 2026 20:53:19 +0000
Message-ID: <585609.r5832554818@nixpkgs.nixlore.dev>
In-Reply-To: <585609@nixpkgs.nixlore.dev>
References: <585609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585609#pullrequestreview-5832554818
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Verified that all of `{python3{13,14}Packages.,}gftools` build on `x86_64-linux`
- I guess we shouldn't be concerned about https://github.com/googlefonts/gftools/commit/99e6801d718972bb71a174fb194d4266518a2a6c for this update because our fontc is old enough to support neither `--export` nor `--instance` anyway

Reviewed-by: thunze <thunze@users.noreply.github.com>
