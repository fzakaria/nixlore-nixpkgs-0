From: "sarunint" <sarunint@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] muse-sounds-manager: 1.1.0.587 -> 2.0.4.872
Date: Wed, 06 Aug 2025 18:19:59 +0000
Message-ID: <431527.c3161143627@nixpkgs.nixlore.dev>
In-Reply-To: <431527@nixpkgs.nixlore.dev>
References: <431527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431527#issuecomment-3161143627
X-GitHub-Login: sarunint
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~One thing that needs to be addressed before this can be merged.~~

~~Muse Sounds Manager relies on `unzip` to be in `$PATH`. (Especially to unzip the sampler library) Now, I'm not a Nix expert, but I can do some tinkering,  can someone guide me how to do this properly?~~

Edit 2025-08-11: In the span of 5 days, I now learnt about `makeWrapper`. It's amazing.
