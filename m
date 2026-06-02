From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lixPackageSets.*.nixpkgs-review: use lix's nix-eval-jobs
Date: Tue, 02 Jun 2026 06:40:31 +0000
Message-ID: <526938.c4599440218@nixpkgs.nixlore.dev>
In-Reply-To: <526938@nixpkgs.nixlore.dev>
References: <526938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526938#issuecomment-4599440218
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes this does fix the tree output and reduces the warnings - but as you said it doesn't work because of the missing `--apply`.

This is currently tracked [here](https://git.lix.systems/lix-project/lix/issues/1214) if I'm not mistaken.
