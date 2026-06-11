From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kdash: fix source hash
Date: Thu, 11 Jun 2026 08:25:18 +0000
Message-ID: <530639.c4678627199@nixpkgs.nixlore.dev>
In-Reply-To: <530639@nixpkgs.nixlore.dev>
References: <530639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530639#issuecomment-4678627199
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just had a look at the diff. The upstream repository does not have the commit anymore (if you click on the "compare" button in the deleted tag event, you get a 404. But you can still fetch the commit locally (I fetched from this fork: https://github.com/tstenner/kdash ) and compare to the "new" 1.1.2 tag.
> 
> Nothing serious, does not look like some injected backdoors or shit, but to be honest, there's just no excuse for retagging, especially since the changes they introduced could easily be published as 1.1.3.

FWIW, you can also verify that setting `rev = "1d03bb19155ac505a6669e061c61f6956af5f6b7"` produces the old hash.

> I am still in favor of removing this.

Fine by me, you're the maintainer. But let's at least fix it on 26.05 (merge this and then backport?).

It would probably also make sense to inform upstream about this. In my experience, many upstream projects are not aware of the issues that come with deleting/moving tags.
