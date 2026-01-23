From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create fetcher `fetchFromCodeberg`
Date: Fri, 23 Jan 2026 04:14:19 +0000
Message-ID: <482855.c3788107603@nixpkgs.nixlore.dev>
In-Reply-To: <482855@nixpkgs.nixlore.dev>
References: <482855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482855#issuecomment-3788107603
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Isn't this just `fetchFromGitea` with the domain set to codeberg?

Exactly. 
We wouldn't differentiate it unless there's some sort of API difference.

https://github.com/NixOS/nixpkgs/blob/7c6d33d4a7669f9ba8887f31a0c55fd85b0d1ebc/pkgs/by-name/co/codeberg-cli/package.nix#L14-L20
