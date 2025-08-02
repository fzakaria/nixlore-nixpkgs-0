From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMix: add support for removing target config
Date: Sat, 02 Aug 2025 02:53:55 +0000
Message-ID: <429770.c3146157936@nixpkgs.nixlore.dev>
In-Reply-To: <429770@nixpkgs.nixlore.dev>
References: <429770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429770#issuecomment-3146157936
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm open to other's opinions, but mine is we enable it by default. It seems to cause problems with mix2nix, isn't what is intended for deps, and deps_nix will be unaffected.
