From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchNpmDeps may need some fixes for nodejs 24
Date: Sat, 27 Dec 2025 11:32:49 +0000
Message-ID: <474535.c3693919914@nixpkgs.nixlore.dev>
In-Reply-To: <474535@nixpkgs.nixlore.dev>
References: <474535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474535#issuecomment-3693919914
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And not all `buildNpmPackage`/`fetchNpmDeps` packages are affected, I've checked many of them and only a small portion is.

activitywatch: https://hydra.nixos.org/build/316803658/nixlog/7

mattermost: https://hydra.nixos.org/build/316957819/nixlog/5

coc-yank: https://hydra.nixos.org/build/316804887/nixlog/4

promptfoo: https://hydra.nixos.org/build/316817140/nixlog/3
