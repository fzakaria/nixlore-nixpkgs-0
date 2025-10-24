From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] waydroid-nftables: init
Date: Fri, 24 Oct 2025 23:26:20 +0000
Message-ID: <455257.c3445215237@nixpkgs.nixlore.dev>
In-Reply-To: <455257@nixpkgs.nixlore.dev>
References: <455257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455257#issuecomment-3445215237
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nix-build -E '(import ./. {}).waydroid.override { withNftables = true; }'`

Thanks for testing!
You can even use `nix-build -A waydroid-nftables` since I introduced the attribute for convenience :smile:
