From: "nezia1" <nezia1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] formats.kdl: init (usage ergonomics)
Date: Wed, 23 Jul 2025 14:50:18 +0000
Message-ID: <426828.c3108982776@nixpkgs.nixlore.dev>
In-Reply-To: <426828@nixpkgs.nixlore.dev>
References: <426828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426828#issuecomment-3108982776
X-GitHub-Login: nezia1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (there's a `pkgs.lib` right?)

Unfortunately not. `pkgs` functions seem to just be shoved in there arbitrarily, I'd honestly like for this to have some sort of structure, as we have a wonderful namespacing under `lib` but `pkgs` just seem to be way less strict about it.
