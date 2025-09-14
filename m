From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxigraph: 0.4.11 -> 0.5.0
Date: Sun, 14 Sep 2025 20:29:42 +0000
Message-ID: <442720.c3289871630@nixpkgs.nixlore.dev>
In-Reply-To: <442720@nixpkgs.nixlore.dev>
References: <442720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442720#issuecomment-3289871630
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For my usecase I sucessfully imported a dataset and ran some queries. Prior versions got me the same exact result.
I was also able to import the dataset with 0.4.11, then upgrade the database it with 0.5.0, and then run the queries. Also with the correct result.
This was done on `x86_64-linux`.

It looks like changelog wise only "breaking change" is `rdf-star` got deprecated in favor of `rdf-12`. But *"Existing databases are automatically migrated on the first opening with Oxigraph 0.5 to keep most SPARQL queries working."*, so this is probably fine.
