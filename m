From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] R updates
Date: Tue, 07 Jul 2026 13:43:05 +0000
Message-ID: <523821.c4904468591@nixpkgs.nixlore.dev>
In-Reply-To: <523821@nixpkgs.nixlore.dev>
References: <523821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523821#issuecomment-4904468591
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, I just noticed that `jasp-desktop` is not being built because `mle_tools` was marked as broken.

Could you, in the future, try evaluating `jasp-desktop` before merging these bumps? It's probably useful to have the `jasp-desktop` dependency tree be cached.

I will probably open a PR that just sets `broken = false` temporarily on `mle_tools` until the `jaspQualityControl` module has a proper release that does not require it anymore.
