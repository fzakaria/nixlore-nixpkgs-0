From: "Kaydax" <Kaydax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polymc: init at 8.2-unstable-2026-10-29
Date: Mon, 29 Dec 2025 21:54:30 +0000
Message-ID: <461881.c3697620697@nixpkgs.nixlore.dev>
In-Reply-To: <461881@nixpkgs.nixlore.dev>
References: <461881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461881#issuecomment-3697620697
X-GitHub-Login: Kaydax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am against including PolyMC because it seems to me to duplicate the Prism launcher featureset with the change being to essentially break Microsoft's EULA on the Minecraft video game product.

PolyMC is not a duplicate of Prism Launcher, as Prism is a hard fork of PolyMC with ***removed*** features (FTB, Direct Curseforge Downloading).

PolyMC also does not condone piracy and has the same psudo-DRM system in place as Prism, the only difference being a compile flag to toggle it for testing purposes. This is the same as using something like the Forge/Fabric modding sdks, which let users directly boot the game without owning it.

It seems this nixpkg already keeps the DRM enabled, meaning it does not allowed users who download the package to use offline / alternative auth accounts without an account that owns the game.

> In my opinion, the previous SC didn't include the fact that nixpkgs maintainers are expected to interact/establish some sort of relationship with upstream as part of regular package maintenance.

I see nowhere where its mentioned that nixpkg maintainers have to be in some sort of relationship with upstream packages they make flakes for. We have never been in contact with or asked anyone to make a nixpkg for PolyMC, but are happy people are willing to help create and maintain one to help bring back PolyMC to nixpkgs.

>  If upstream maintainers expose nixpkgs maintainers to unsafe situations that the nixpkgs maintainers did not agree to, then that is not acceptable.

I'm very confused on what this actually means

> I am against including PolyMC in-tree, especially how prismlauncher has superseded polymc already.

We were already told we were allowed to be added back into nixpkgs, and prismlauncher does not supersede polymc as polymc has different features compared to prismlauncher (Direct Curseforge downloading, Alternative auth)
