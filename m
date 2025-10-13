From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] intel-oneapi.{base,hpc}: init at 2025.2.1.44
Date: Mon, 13 Oct 2025 03:38:51 +0000
Message-ID: <448561.r3329894038@nixpkgs.nixlore.dev>
In-Reply-To: <448561@nixpkgs.nixlore.dev>
References: <448561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448561#pullrequestreview-3329894038
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

You missed one replacement in `passthru.tests`.

Also, these can't go in `by-name` since `package.nix` isn't a derivation (see the failed linter check).
