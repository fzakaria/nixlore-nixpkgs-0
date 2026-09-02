From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] libmodsecurity: migrate to pcre2
Date: Wed, 02 Sep 2026 18:48:33 +0000
Message-ID: <555744.c5514651499@nixpkgs.nixlore.dev>
In-Reply-To: <555744@nixpkgs.nixlore.dev>
References: <555744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555744#issuecomment-5514651499
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

iirc if you have to fix confllcts when cherry picking you just have to add a header with the reason why the original patch could not be kept as is. CI will tell you the name of the header, I don't remember it. Conflicts constitute a valid reason imo, and backports will remain possible.
