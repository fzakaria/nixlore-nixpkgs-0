From: "mayl" <mayl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Suitesparse: 5.13.0 -> 7.12.1
Date: Mon, 13 Apr 2026 00:18:06 +0000
Message-ID: <488524.c4233066230@nixpkgs.nixlore.dev>
In-Reply-To: <488524@nixpkgs.nixlore.dev>
References: <488524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488524#issuecomment-4233066230
X-GitHub-Login: mayl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reminding me about this, I should just close this.  

I needed SuiteSparse for Emerge and needed a version new enough to produce package config files so the python bindings could find it.  I initially thought I would do an upstream update (this), but I don't have a way to test all the various configurations and only really needed a subset, so I wound up just [packaging it myself](https://github.com/mayl/EMerge_Nix_Flake/blob/master/suitesparse.nix

Thanks for highlighting the other PR's in work, if Nixpkgs includes a newer version I might be able to just use that in my flake instead.
