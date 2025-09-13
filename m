From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: anyrun: version 25.9.0 - no search results, plugins don't load
Date: Sat, 13 Sep 2025 10:49:33 +0000
Message-ID: <442137.c3288082011@nixpkgs.nixlore.dev>
In-Reply-To: <442137@nixpkgs.nixlore.dev>
References: <442137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442137#issuecomment-3288082011
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason the plugins are no longer automatically discovered is because `anyrun` no longer inspects the `ANYRUN_PLUGINS` variable that [was set in the wrapper here](https://github.com/NixOS/nixpkgs/blob/6f3c86e15fd3ecb62378ca23eb8c698b97f3392d/pkgs/by-name/an/anyrun/package.nix#L49-L53). This seems to have been lost in https://github.com/anyrun-org/anyrun/commit/51b67efb4c7276d3f7021adf438310124043d5d7.
