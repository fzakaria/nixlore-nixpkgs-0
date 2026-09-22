From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cosmic-comp: add xrdb to PATH
Date: Tue, 22 Sep 2026 07:56:22 +0000
Message-ID: <565236.c5773045805@nixpkgs.nixlore.dev>
In-Reply-To: <565236@nixpkgs.nixlore.dev>
References: <565236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565236#issuecomment-5773045805
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> latent failures where a package builds on hydra but doesn't with the option that gets set by the module. Finally, it can trigger an expensive recompilation on hardware that's ill-suited for it unexpectedly.

That's what NixOS tests are for. Add them to the package's passthru tests, hydra will build and cache them.
