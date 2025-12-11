From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: intersect given and available `meta.platforms`
Date: Thu, 11 Dec 2025 09:20:55 +0000
Message-ID: <457308.c3641003737@nixpkgs.nixlore.dev>
In-Reply-To: <457308@nixpkgs.nixlore.dev>
References: <457308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457308#issuecomment-3641003737
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you explain again why we need this change? As I understand it, when I add a platform to `meta.platforms` that isn't supported by the go toolchain, this change will silently remove the unsupported platform from `meta.platforms`.  Should we maybe throw a warning in this case, too?
