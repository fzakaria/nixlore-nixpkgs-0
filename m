From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: clean up 'meta = with' pattern
Date: Tue, 30 Sep 2025 13:23:08 +0000
Message-ID: <443046.c3352141150@nixpkgs.nixlore.dev>
In-Reply-To: <443046@nixpkgs.nixlore.dev>
References: <443046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443046#issuecomment-3352141150
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I forgot to say that we need to do #438559 first, to avoid unrelated changes to the same files (even with `--only` there might be *other*, unrelated, unused `with` clauses removed). Also, this makes things much easier to handle, ofc, because we will have nixf-diagnose in treefmt already then.
