From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] retch: init at 0.3.25
Date: Thu, 25 Jun 2026 19:44:37 +0000
Message-ID: <535318.c4803554289@nixpkgs.nixlore.dev>
In-Reply-To: <535318@nixpkgs.nixlore.dev>
References: <535318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535318#issuecomment-4803554289
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello! Package does not meet [Nixpkgs guidelines](https://github.com/NixOS/nixpkgs/tree/master/pkgs#quick-start-to-adding-a-package). I recommend adding the package to your NUR, or adding a `default.nix` file to the upstream repo (or both!). Once your package has grow a community around it in the future, we can reevaluate then. Thanks!

I also personally think merging packages that are maintained upstream by the nixpkgs maintainer should have a much higher burden then normal packages, as they effectively allow you to push whatever you want to Nixpkgs without anyone else's approval (after the first merge).
