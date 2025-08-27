From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ofxclient: drop
Date: Wed, 27 Aug 2025 16:16:27 +0000
Message-ID: <436948.c3228874702@nixpkgs.nixlore.dev>
In-Reply-To: <436948@nixpkgs.nixlore.dev>
References: <436948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436948#issuecomment-3228874702
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Worth dropping `ledger-autosync`? It was also mentioned in #327239

You'll have to, because it depends on `ofxclient` and currently fails to eval. The alternative is `meta.broken = true` for it and remove `ofxclient`, but that is arguably worse
