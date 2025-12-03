From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gst-python: fix installCheckPhase
Date: Wed, 03 Dec 2025 01:06:38 +0000
Message-ID: <466937.c3604595985@nixpkgs.nixlore.dev>
In-Reply-To: <466937@nixpkgs.nixlore.dev>
References: <466937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466937#issuecomment-3604595985
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > print verbose messages (to enable debugging)
> 
> Why should we do so on Hydra though?

The errors on Hydra are thoroughly opaque (see example above) so I was thinking about future debugging. Easy enough to change if you prefer.
