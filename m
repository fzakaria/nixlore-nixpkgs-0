From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldns: 1.8.4 -> 1.9.0
Date: Sun, 08 Mar 2026 17:35:38 +0000
Message-ID: <467955.c4019627354@nixpkgs.nixlore.dev>
In-Reply-To: <467955@nixpkgs.nixlore.dev>
References: <467955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467955#issuecomment-4019627354
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Verified by building ssh with ldns ``nix build --impure --expr 'with import ./. {}; openssh.override { withLdns = true; }'``
