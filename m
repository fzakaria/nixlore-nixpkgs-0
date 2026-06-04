From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: remove shlok
Date: Thu, 04 Jun 2026 11:16:17 +0000
Message-ID: <523732.r4427320918@nixpkgs.nixlore.dev>
In-Reply-To: <523732@nixpkgs.nixlore.dev>
References: <523732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523732#pullrequestreview-4427320918
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I believe you need to remove them from `pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml` since `pkgs/development/haskell-modules/hackage-packages.nix` is auto generated.
