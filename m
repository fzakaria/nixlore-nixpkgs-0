From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Modular services: no `pkgs`
Date: Sat, 23 Aug 2025 19:23:32 +0000
Message-ID: <435092.c3217273564@nixpkgs.nixlore.dev>
In-Reply-To: <435092@nixpkgs.nixlore.dev>
References: <435092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435092#issuecomment-3217273564
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still kind want a separate by-name pass to collect all the services, rather than doing `passthru.services`, to have a stronger package set vs service set separation (but sharinging the underlying `by-name` directory so the names are forced to be in sync).

But ultimately, I'm more keen in seeing all our services things (NixOS, nix-darwin, home-manager, etc.) converted to modular services than I care about these details.
