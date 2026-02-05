From: "cromachina" <cromachina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: poedit
Date: Thu, 05 Feb 2026 16:16:17 +0000
Message-ID: <480007.c3854701128@nixpkgs.nixlore.dev>
In-Reply-To: <480007@nixpkgs.nixlore.dev>
References: <480007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480007#issuecomment-3854701128
X-GitHub-Login: cromachina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took a look at hydra again and it seems like it's fixed on a more recent commit, probably because of the main `boost` package being bumped in version:

Poedit recent successful build on staging:
https://hydra.nixos.org/build/320606668

Boost change (merged to staging):
https://github.com/NixOS/nixpkgs/pull/460515

I'm guessing this can just be closed when staging merges to unstable.
