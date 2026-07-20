From: "kacper-uminski" <kacper-uminski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codechecker: Split base components out into unwrapped package
Date: Mon, 20 Jul 2026 14:03:03 +0000
Message-ID: <541962.c5023119322@nixpkgs.nixlore.dev>
In-Reply-To: <541962@nixpkgs.nixlore.dev>
References: <541962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541962#issuecomment-5023119322
X-GitHub-Login: kacper-uminski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The same error happens with `nix run github:nixos/nixpkgs#codechecker server`, so maybe some dependency update is breaking stuff? ~(Edit: This works fine on stable 26.05.)~ Edit 2: Never mind, it fails there too. My bad.
