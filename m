From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mlx: 0.32.0 -> 0.32.1
Date: Wed, 19 Aug 2026 01:43:34 +0000
Message-ID: <553803.c5336471847@nixpkgs.nixlore.dev>
In-Reply-To: <553803@nixpkgs.nixlore.dev>
References: <553803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553803#issuecomment-5336471847
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage FYI this `mlx` version bump will break `mlx-vlm` that is currently on a quite old `0.4.4` version. Looks like the first version that is compatible with `mlx` 0.32.1 was released 5h ago: https://github.com/Blaizzy/mlx-vlm/releases/tag/v0.6.15

I've looked at what it would take to get `mlx-vlm` bump to 0.6.15 and it's not too trivial. First, `mlx-audio` will need to be packaged. Also, a bunch of tests fail on Darwin with `No Metal back-end.` And there are more issues to solve. I can't attend to this bump now. Could you please move `mlx-vlm` forward for 0.6.15+ so that we can bump `mlx` here without breaking `mlx-vlm`?
