From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kdash: fix source hash
Date: Thu, 11 Jun 2026 08:19:59 +0000
Message-ID: <530639.c4678588249@nixpkgs.nixlore.dev>
In-Reply-To: <530639@nixpkgs.nixlore.dev>
References: <530639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530639#issuecomment-4678588249
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just had a look at the diff. The upstream repository does not have the commit anymore (if you click on the "compare" button in the deleted tag event, you get a 404.
But you can still fetch the commit locally (I fetched from this fork: https://github.com/tstenner/kdash ) and compare to the "new" 1.1.2 tag.

Nothing serious, does not look like some injected backdoors or shit, but to be honest, there's just no excuse for retagging, especially since the changes they introduced could easily be published as 1.1.3.

I am still in favor of removing this.
