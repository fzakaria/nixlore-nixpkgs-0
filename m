From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.{pcre-light,regex-pcre}: mark broken
Date: Sat, 31 Oct 2026 22:06:54 +0000
Message-ID: <581507.c6549763858@nixpkgs.nixlore.dev>
In-Reply-To: <581507@nixpkgs.nixlore.dev>
References: <581507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581507#issuecomment-6549763858
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, marked as broken in in broken.yaml and managed to run `regenerate-hackage-packages.sh` without `--fast`, although the amount of packages in transitive-broken.yaml seems to be a bit high.
