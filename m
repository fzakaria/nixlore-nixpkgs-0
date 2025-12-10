From: "SaulFromRobots" <SaulFromRobots@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildMozillaMach: build without local AI dependencies?
Date: Wed, 10 Dec 2025 09:39:15 +0000
Message-ID: <469501.c3636192893@nixpkgs.nixlore.dev>
In-Reply-To: <469501@nixpkgs.nixlore.dev>
References: <469501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469501#issuecomment-3636192893
X-GitHub-Login: SaulFromRobots
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eclairevoyant I do have this enabled, and I also seemingly have the cache enabled (`nix.settings.substituters` includes `"https://cuda-maintainers.cachix.org/" "https://nix-community.cachix.org/"`). I suspect that all the cuda cache builds a branch other then the one I am on that causes universal cache misses. If I could force all ML-related dependencies of the buildMozillaMach package to build without cuda support (acceptable because I don't need hardware acceleration on software that I will never need), would they instead be cache hits? If so, how would I achieve this?
