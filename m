From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Modular services tracking
Date: Tue, 03 Mar 2026 21:03:59 +0000
Message-ID: <428084.c3993528142@nixpkgs.nixlore.dev>
In-Reply-To: <428084@nixpkgs.nixlore.dev>
References: <428084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428084#issuecomment-3993528142
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As someone who already uses a few NixOS service modules to generate non-systemd daemons, I can say I have sometimes absurd hacks to extract the config file and command line parameters from the less conveniently structured modules, and having better official way to get these uniformly and from the proper level of abstraction would be nice, and I think some shape of prepare/launch/cleanup split maps well to systemd and also to whatever else, and service-manager-specific things living in the attributes I don't evaluate will cost me little.
