From: "Uzlkav" <Uzlkav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] traceway-cli: init at 1.8.14
Date: Sat, 20 Jun 2026 19:16:32 +0000
Message-ID: <528966.c4759732749@nixpkgs.nixlore.dev>
In-Reply-To: <528966@nixpkgs.nixlore.dev>
References: <528966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528966#issuecomment-4759732749
X-GitHub-Login: Uzlkav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The current Traceway server is container-based rather than a Nix-packageable binary

I found a [page](https://docs.tracewayapp.com/server/local-setup) in the docs about a non-container setup, does seems like it would not be the easiest derivation. Regardless, I think this is clearer and avoids future problems. Building locally to test
