From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jdk{8,11,17,23,24}: always enable __structuredAttrs; cleanup
Date: Wed, 16 Jul 2025 18:12:24 +0000
Message-ID: <425773.c3079735202@nixpkgs.nixlore.dev>
In-Reply-To: <425773@nixpkgs.nixlore.dev>
References: <425773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425773#issuecomment-3079735202
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> in my opinion it is better to target staging and change for the better code now. Conditionals to prevent a mass rebuild like that are only useful to get a change quicker to master until it can be cleaned up in a mass rebuild, but there is no rush to enable debuginfo for jdk8.

I don't really have an opinion on this, I'm open to whatever is preferred. If we go through with the mass rebuild, do you think it would be better to do this for all derivations with `__structuredAttrs = true` (i.e. put these changes into "mkDerivation") instead? Or do we just do it for this derivation?
