From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build failure: No package metadata was found for python-tree-sitter-bash/...
Date: Mon, 27 Jul 2026 04:37:14 +0000
Message-ID: <545533.c5087323089@nixpkgs.nixlore.dev>
In-Reply-To: <545533@nixpkgs.nixlore.dev>
References: <545533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545533#issuecomment-5087323089
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `python-` prefix needs to be removed from the pname: https://pypi.org/project/tree-sitter-bash/.
