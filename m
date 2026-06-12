From: "xyz-nobody" <xyz-nobody@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update signal-cli to 0.14.5
Date: Fri, 12 Jun 2026 23:03:43 +0000
Message-ID: <531174.c4696230916@nixpkgs.nixlore.dev>
In-Reply-To: <531174@nixpkgs.nixlore.dev>
References: <531174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531174#issuecomment-4696230916
X-GitHub-Login: xyz-nobody
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All checks are green on my side.

  Tested locally:
  - `nix-build -A signal-cli`
  - `./result/bin/signal-cli --version`
  
  I also tested this on my NixOS laptop by adding the updated package to my system configuration. `signal-cli --version` reports `0.14.5`, and my usual signal-cli workflow works as expected.
