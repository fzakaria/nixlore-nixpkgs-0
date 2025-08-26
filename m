From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc: cannot satisfy -package-id base-4.19.2.0-32b8
Date: Tue, 26 Aug 2025 16:22:13 +0000
Message-ID: <437144.c3224887433@nixpkgs.nixlore.dev>
In-Reply-To: <437144@nixpkgs.nixlore.dev>
References: <437144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437144#issuecomment-3224887433
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, weird. Sadly, I cannot reproduce this. I tried `nix shell nixpkgs/nixos-unstable#ghc` on multiple machines and used runghc. I never encountered your error.
