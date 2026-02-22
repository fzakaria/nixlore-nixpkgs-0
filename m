From: "craigfurman" <craigfurman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.telescope-nvim: add plenary-nvim dependency
Date: Sun, 22 Feb 2026 12:32:16 +0000
Message-ID: <492746.c3940863736@nixpkgs.nixlore.dev>
In-Reply-To: <492746@nixpkgs.nixlore.dev>
References: <492746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492746#issuecomment-3940863736
X-GitHub-Login: craigfurman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, I can bisect nixpkgs and home-manager and will see if I can get to the bottom of this (I bumped both at the same time, probably not smart). Will update here. Might be a few days before I get time to do this.

Sorry for the imprecision / assumptions in the original PR!

Just to clarify something: are vim overrides redundant for all/some lua based plugins? i.e. there are 2 routes to configuring buildInputs for these packages?
