From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kiwix-serve: init module
Date: Thu, 05 Mar 2026 00:09:38 +0000
Message-ID: <496047.c4001114178@nixpkgs.nixlore.dev>
In-Reply-To: <496047@nixpkgs.nixlore.dev>
References: <496047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496047#issuecomment-4001114178
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally, I'd replace `zimPaths`:

1. No chance at naming conflicts (not sure how kiwix handle those).
2. If you use `zimPaths` to reference ZIMs in the nix store will include the derivation hash (unless the ZIM is wrapped in a directory).
