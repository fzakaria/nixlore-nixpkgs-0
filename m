From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.direnv-nvim: init at 2025-08-26
Date: Mon, 22 Sep 2025 14:33:57 +0000
Message-ID: <443817.c3319435209@nixpkgs.nixlore.dev>
In-Reply-To: <443817@nixpkgs.nixlore.dev>
References: <443817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443817#issuecomment-3319435209
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is not really our job as a distribution, I don't see a reason why we should hold back this PR, even though solution would be ugly. It's user's responsibility to choose whatever plugin they prefer, and we should not stand in the way

I agree, but committing on a given namespace choice is a non-reversible operation.
Also, as these plugins are very young, I would say that it makes sense to wait for a bit before packaging them both.
If one clearly comes on top in the next weeks, I would rather wait and let it claim the `vimPlugins.direnv-nvim` attribute name.

I think that having both plugins packaged right now, prefixed by their author's name is very impractical for the user.
