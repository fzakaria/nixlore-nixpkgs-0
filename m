From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/config/lix: init
Date: Mon, 22 Sep 2025 20:39:57 +0000
Message-ID: <445223.c3321414955@nixpkgs.nixlore.dev>
In-Reply-To: <445223@nixpkgs.nixlore.dev>
References: <445223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445223#issuecomment-3321414955
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not super easy to review, as I only have nix-darwin systems and this happens completely in nixos. :/

As ar as I understand how this works, the previous way of doing this, with the lixPackageSets had the advantage that ofborg/hydra built all the different package sets. With this approach we get to build those packages ourselves, right?

That being said, I was hoping that the existing packageSets could be reworked slightly, so they can serve as the backend for this NixOS overlay. Is that something that is a) even possible and b) upstream able? I have heard that the project does not do overlays as part of nixpkgs, but a packageSet that can also be used as an overlay could perhaps be fine? Another advantage of this approach would be that we can share the brunt of the work (creating the package sets/ overlays in nixpkgs instead having to replicate them in nix-darwin, nixos and everything else).

Other than that, this is way simpler than what I had gotten out of talking to @yayayayaka and you about how this might be done. I really like how clean and simple this has come out.
