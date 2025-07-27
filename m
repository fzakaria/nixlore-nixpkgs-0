From: "TheCataliasTNT2k" <TheCataliasTNT2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/syncthing: does not accept key and cert per sops
Date: Sun, 27 Jul 2025 22:37:40 +0000
Message-ID: <428930.c3124767257@nixpkgs.nixlore.dev>
In-Reply-To: <428930@nixpkgs.nixlore.dev>
References: <428930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428930#issuecomment-3124767257
X-GitHub-Login: TheCataliasTNT2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also I don't think you need to manually set the path in sops.secrets.<key>.path since setting services.syncthing.[cert | key] should do that for you, but it probably doesn't matter.

If I use the commented stuff, syncthing will start up, but regenerate the certificates on each restart.
