From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages: add coqWithPackages/coqWithPackages' functions
Date: Fri, 19 Sep 2025 16:27:35 +0000
Message-ID: <444257.r3245727607@nixpkgs.nixlore.dev>
In-Reply-To: <444257@nixpkgs.nixlore.dev>
References: <444257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444257#pullrequestreview-3245727607
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Very nice change. 

In general the practice has been to have this a function upon the executable package itself, not the package set. Examples:

1. Python: `python3Package.python.withPkgs`
2. Hunspell: `hunspell.withDicts`
3. Typst: `typst.withPackages`

So to make it more consistent I would recommend moving it to the Coq/Rocq executable package passthru attributes.
