From: "mmfallacy" <mmfallacy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/vim: fix instructions on vim-plugins-updater update
Date: Sat, 30 Aug 2025 10:35:57 +0000
Message-ID: <438307.c3239179253@nixpkgs.nixlore.dev>
In-Reply-To: <438307@nixpkgs.nixlore.dev>
References: <438307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438307#issuecomment-3239179253
X-GitHub-Login: mmfallacy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've removed the unnecessary formatting changes.

For the suggested logic changes within the maintainer script, I believe it would be best to put that in a separate PR instead of bundling it with this. In the meantime, should I update the CLI help message first in a separate commit for consistency? 

I personally think that the `update` script should instead ask for a similar "[owner]/[repo]" scheme akin to what `add` asks for.
