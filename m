From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell{,Packages}: use recurseIntoAttrs
Date: Wed, 27 Aug 2025 12:51:54 +0000
Message-ID: <437195.c3228090143@nixpkgs.nixlore.dev>
In-Reply-To: <437195@nixpkgs.nixlore.dev>
References: <437195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437195#issuecomment-3228090143
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it will show up on both.

Hydra may no longer need it due to a quirk of `nix-eval-jobs`: <https://github.com/NixOS/hydra/commit/d84ff32ce600204c6473889a3ff16cd6053533c9#r162272621>.

Overall this change seems fine. It could hurt `nix-env` performance which is maybe worth testing since it could be problematic for unrelated downstream use.
