From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: afew: pkg_resource not found at run time
Date: Mon, 13 Jul 2026 21:39:12 +0000
Message-ID: <541332.c4962942494@nixpkgs.nixlore.dev>
In-Reply-To: <541332@nixpkgs.nixlore.dev>
References: <541332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/541332#issuecomment-4962942494
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We do not propagate versioned attributes in the python package set, since it would leak all over the package set.

But since you're in an application you actually can do that, I guess.
