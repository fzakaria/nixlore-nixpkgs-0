From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart-proxy: init at 1.0.0
Date: Fri, 12 Jun 2026 22:44:08 +0000
Message-ID: <530918.c4696045744@nixpkgs.nixlore.dev>
In-Reply-To: <530918@nixpkgs.nixlore.dev>
References: <530918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530918#issuecomment-4696045744
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you provide example? Or if there's a published style guide, would be happy to review.

@debtquity I added an example in your other PR, but take a look at https://github.com/NixOS/nixpkgs/blob/bd0ff2d3eac24699c3664d5966b9ef36f388e2ca/pkgs/by-name/st/stalwart/package.nix
See how there are empty lines between `version` and `src`, `src` and `cargoHash`, etc? It makes it easier to read the file if only related attributes are placed together (e.g., `buildNoDefaultFeatures` and `buildFeatures` in the stalwart.nix package)

I don't think there is an official style guide for this, but almost all packages in nixpkgs do this.
