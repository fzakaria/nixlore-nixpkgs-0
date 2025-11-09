From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: devenv
Date: Sun, 09 Nov 2025 16:50:46 +0000
Message-ID: <459720.c3508515074@nixpkgs.nixlore.dev>
In-Reply-To: <459720@nixpkgs.nixlore.dev>
References: <459720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459720#issuecomment-3508515074
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since this package is listed as being a release-critical package, how is it that a change where that build fails was merged to nixos-25.05? https://github.com/NixOS/nixpkgs/blob/01607ed4fab10fa696fa95c2f15e0084ff266e1c/pkgs/top-level/release.nix#L241C14-L241C20 shows it in the list for unstable - is there a separate list somewhere for nixos-25.05 which is missing this package? Should it be added to that list as well?

See https://github.com/NixOS/nixpkgs/pull/460097
