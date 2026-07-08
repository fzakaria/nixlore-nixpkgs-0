From: "lazulyra" <lazulyra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mango: rename from mangowc
Date: Wed, 08 Jul 2026 15:23:57 +0000
Message-ID: <539030.c4916387901@nixpkgs.nixlore.dev>
In-Reply-To: <539030@nixpkgs.nixlore.dev>
References: <539030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539030#issuecomment-4916387901
X-GitHub-Login: lazulyra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry, missed this in #534515, should've renamed the module too. Thanks for catching it and following up. Tested locally with both `programs.mangowc` and `programs.mango`, both build successfully. Although I don't see the need to change the package name in release notes(since it's still named as `mangowc`), pointing to the correct repository seems fine.

Unfortunately, if I don't change the ref (#opt-programs.mango(wc).enable), it fails to build the manual; I've been trying to get redirects.json to work with it but no luck there. Would leaving the package as [mangowc] but changing the link be preferable?
