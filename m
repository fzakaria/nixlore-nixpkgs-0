From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.plotly: fix build with pytest 9 and numpy 2.4
Date: Tue, 24 Feb 2026 22:19:20 +0000
Message-ID: <493409.r3850801628@nixpkgs.nixlore.dev>
In-Reply-To: <493409@nixpkgs.nixlore.dev>
References: <493409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493409#pullrequestreview-3850801628
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for handling this, and especially for upstreaming the patches.
Actually, I would prefer if we would `fetchpatch` them directly, instead of vendoring them.
