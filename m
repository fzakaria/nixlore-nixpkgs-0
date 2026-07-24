From: "aviallon" <aviallon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wrappers: verify that capabilities strings are valid
Date: Fri, 24 Jul 2026 18:13:28 +0000
Message-ID: <502310.r4775675829@nixpkgs.nixlore.dev>
In-Reply-To: <502310@nixpkgs.nixlore.dev>
References: <502310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502310#pullrequestreview-4775675829
X-GitHub-Login: aviallon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I love the idea, but, I believe having original source code inside nixpkgs directly is quite uncommon.

Usually, you'd write the program in a dedicated project (which may be adopted by nix-community), and then you package it, and wire it up.
