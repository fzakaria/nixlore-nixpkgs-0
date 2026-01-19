From: "nwf" <nwf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.lxml: fix cross-compilation
Date: Mon, 19 Jan 2026 05:25:23 +0000
Message-ID: <481481.c3766462874@nixpkgs.nixlore.dev>
In-Reply-To: <481481@nixpkgs.nixlore.dev>
References: <481481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481481#issuecomment-3766462874
X-GitHub-Login: nwf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The CI failure appears simply to be that having touched lxml induces more than an hour's worth of rebuilds.  I had no idea this package was that popular.  Ah well, `staging` branch it is!
