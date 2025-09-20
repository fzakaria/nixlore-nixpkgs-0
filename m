From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: remove optional builtins prefixes from prelude functions
Date: Sat, 20 Sep 2025 13:06:39 +0000
Message-ID: <444432.c3314959411@nixpkgs.nixlore.dev>
In-Reply-To: <444432@nixpkgs.nixlore.dev>
References: <444432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444432#issuecomment-3314959411
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> These "whoops, this changed a comment, but it probably shouldn't" comments indicate to me that replaces like this should really be done AST-aware, for example with ast-grep.

While I agree in general, having read through the changes, they're small enough and occur in few enough comments that in this case a split PR is quite mergeable.
