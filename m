From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: Fix dangling symlinks build failure
Date: Thu, 07 Aug 2025 23:33:45 +0000
Message-ID: <426971.c3166129420@nixpkgs.nixlore.dev>
In-Reply-To: <426971@nixpkgs.nixlore.dev>
References: <426971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426971#issuecomment-3166129420
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(FWIW I tried just replacing ln_s with cp inconditonally and it didn't seem to work (nor rebuild lots of things), nix-bundle-install.rb has similar code and looks like it could be a better candidate. Leaving it to build while I'm out)
