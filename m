From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] md2: init at 0.3.0
Date: Mon, 29 Jun 2026 20:37:51 +0000
Message-ID: <536794.c4836803801@nixpkgs.nixlore.dev>
In-Reply-To: <536794@nixpkgs.nixlore.dev>
References: <536794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536794#issuecomment-4836803801
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello! Package does not meet [Nixpkgs guidelines](https://github.com/NixOS/nixpkgs/tree/master/pkgs#quick-start-to-adding-a-package). I recommend adding the package to your NUR, or adding a `default.nix` file to the upstream repo (or both!). Once your package has grow a community around it in the future, we can reevaluate then. Thanks!

I also personally think merging packages that are maintained upstream by the nixpkgs maintainer should have a much higher burden then normal packages, as they effectively allow you to push whatever you want to Nixpkgs without anyone else's approval (after the first merge).
