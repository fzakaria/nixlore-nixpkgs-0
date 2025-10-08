From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/dolibarr: support PostgreSQL + H2O
Date: Wed, 08 Oct 2025 16:33:47 +0000
Message-ID: <449173.c3382357402@nixpkgs.nixlore.dev>
In-Reply-To: <449173@nixpkgs.nixlore.dev>
References: <449173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449173#issuecomment-3382357402
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I saw that it wasn’t going to be much to remove a `mkMerge` layer. I would assume this would evaluate a tad faster, but really, I want to pull back a level of indentation for it to be easier to read. …Tho it does hurt the review’s readability _if_ you don’t hide the whitespace (but since it’s in a separate commit, it shouldn’t be too bad).

_OR_ think if it as making the Nixpkgs tarball just a tiny bit smaller since we aren’t including extra whitespace :P
