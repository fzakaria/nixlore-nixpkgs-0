From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: stackage LTS 24.34 -> LTS 24.36
Date: Tue, 31 Mar 2026 15:55:57 +0000
Message-ID: <504509.c4163683142@nixpkgs.nixlore.dev>
In-Reply-To: <504509@nixpkgs.nixlore.dev>
References: <504509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504509#issuecomment-4163683142
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The first rebuild is complete. Since https://github.com/cdepillabout/nix-haskell-updates-status is currently broken, I went through the job logs. The most impactful failures are [`pandoc`](https://hydra.nixos.org/build/325269089) (@maralorn, @sternenseemann) and [`criterion`](https://hydra.nixos.org/build/325265871).
