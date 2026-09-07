From: "theSuess" <theSuess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-compute-runtime: fix driver output path
Date: Mon, 07 Sep 2026 12:01:07 +0000
Message-ID: <560627.c5570306277@nixpkgs.nixlore.dev>
In-Reply-To: <560627@nixpkgs.nixlore.dev>
References: <560627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560627#issuecomment-5570306277
X-GitHub-Login: theSuess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The built drivers remain in `$out` after this change and are installed correctly when using `intel-compute-runtime` in `hardware.graphics.extraPackages`

As far as I can tell `$drivers` is only ever referenced in this package and I couldn't find any references to it in the nix source code either so I'm not sure where this came from in the first place
