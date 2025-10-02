From: "eliahreeves" <eliahreeves@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nixos: Regression: Latest graphical isos don't work on my laptop. Old installations can't update
Date: Thu, 02 Oct 2025 23:23:30 +0000
Message-ID: <448088.c3363596978@nixpkgs.nixlore.dev>
In-Reply-To: <448088@nixpkgs.nixlore.dev>
References: <448088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448088#issuecomment-3363596978
X-GitHub-Login: eliahreeves
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am honestly at a loss for what it could be. Fairly confident its not kernel. I am not even sure how to answer what version works. If you download a slightly older iso with nix 25.05 everything works fine. Currently I am tracking unstable at this commit: (https://github.com/NixOS/nixpkgs/commit/20075955deac2583bb12f07151c2df830ef346b4) and all is well. I believe this is close to the last working commit. Right now if I update my flake and rebuild it all falls apart. If I update the flake and change to LTS kernel instead of latest it still breaks. Do you have advice on how to narrow down the issue? It's a pretty catastrophic failure, like I can't even get to a tty if I update. On arch I was able to get to a tty, but it would consistently freeze at shutdown and there was a kworker process using my whole cpu always.
