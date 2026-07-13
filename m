From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.attrsets.mergeAttrsList: simplify
Date: Mon, 13 Jul 2026 03:03:46 +0000
Message-ID: <541292.c4954048695@nixpkgs.nixlore.dev>
In-Reply-To: <541292@nixpkgs.nixlore.dev>
References: <541292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541292#issuecomment-4954048695
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we have any cases where the `'` suffix on functions is used for things other than strictness? I’d expect `mergeAttrsList'` to be a strict variant

I'd be fine with making `mergeAttrsList'` the one where later elements take precedence and not guarantee anything for `mergeAttrsList` and we can list the backwards incompatibility in the release notes.
