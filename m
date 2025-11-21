From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: modules-closure: allowMissing can be an array of module names
Date: Fri, 21 Nov 2025 00:44:34 +0000
Message-ID: <459594.c3560816319@nixpkgs.nixlore.dev>
In-Reply-To: <459594@nixpkgs.nixlore.dev>
References: <459594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459594#issuecomment-3560816319
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This feels like a change that is specific to the luksroot module as well. After looking further into this, it appears that `cryptd` would not strictly be required for luks to operate correctly. Maybe @flokli has more context around the change? I realize it was made quite awhile ago :P ([f2a9f9a](https://github.com/NixOS/nixpkgs/commit/f2a9f9aeab5016d28ab4bcf6da81924ceecdd676)).
> 
> Please check the commit you're quoting. This was fixing some caps lock led issues, mostly me doing [#12456 (comment)](https://github.com/NixOS/nixpkgs/issues/12456#issuecomment-317293890) to close that issue. There's no cryptd related change in the linked commit.

Ah of course, so sorry! Please disregard, I `git-blame`ed with many, many `-C`'s and still did not come to the original author.
