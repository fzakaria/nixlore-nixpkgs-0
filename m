From: "wrench-exile-legacy" <wrench-exile-legacy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailspring: fix indefinite build hang during electron packaging
Date: Mon, 29 Jun 2026 05:52:14 +0000
Message-ID: <535845.c4829376174@nixpkgs.nixlore.dev>
In-Reply-To: <535845@nixpkgs.nixlore.dev>
References: <535845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535845#issuecomment-4829376174
X-GitHub-Login: wrench-exile-legacy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to this pr avoiding needless I/O, which could improve build times (though I'm unsure how substantial this is), I will be reopening this for now even though #536292 feels like a more "standard" fix.
