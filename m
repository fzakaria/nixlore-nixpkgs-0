From: "attoknot" <attoknot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hunspellDicts.fr-*: 5.3 -> 7.7, dicollecte.org -> grammalecte.net; fr-moderne: remove
Date: Mon, 27 Jul 2026 02:38:20 +0000
Message-ID: <546121.c5086732908@nixpkgs.nixlore.dev>
In-Reply-To: <546121@nixpkgs.nixlore.dev>
References: <546121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546121#issuecomment-5086732908
X-GitHub-Login: attoknot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I removed the alias of the `fr-moderne`. Because `rstudio` iterates through all of the entries of `hunspellDicts`. Removing the alias is simpler. Objections are welcome, in which case I will hardcode rstudio to skip fr-moderne.
