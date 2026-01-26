From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mozc: make ibus dependency optional (opt-in)
Date: Mon, 26 Jan 2026 14:21:55 +0000
Message-ID: <483843.c3799857144@nixpkgs.nixlore.dev>
In-Reply-To: <483843@nixpkgs.nixlore.dev>
References: <483843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483843#issuecomment-3799857144
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Users configuring their system using `(pkgs.)mozc` would obtain a non-ibus version, possibly breaking configurations. As the [NixOS Packages Search](https://search.nixos.org/packages) turns up `ibus-engines.mozc` alone, I expect this scenario to be uncommon.

The search also doesn't return python3, so I would be careful with that assumption.
