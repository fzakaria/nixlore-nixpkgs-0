From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: anki: `withAddons` causes spurious config update warnings
Date: Mon, 29 Sep 2025 13:50:35 +0000
Message-ID: <447179.c3347087236@nixpkgs.nixlore.dev>
In-Reply-To: <447179@nixpkgs.nixlore.dev>
References: <447179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447179#issuecomment-3347087236
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still believe the correct solution is actually for add-ons to not update their config for no reason. I've made sure that's true for all add-ons packaged so far. 
In the case of re-color you probably just aren't configuring it fully. See https://discourse.nixos.org/t/how-to-configure-addons-installed-with-anki-withaddons/66375/9?u=junestepp
I want to add some more documentation on how to configure some of the add-ons packaged, but haven't bothered yet, since nixpkgs PRs tend to be a chore to get merged.
