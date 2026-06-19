From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.psycopg: move postgresql tests to passthru
Date: Fri, 19 Jun 2026 19:45:12 +0000
Message-ID: <531328.c4754293512@nixpkgs.nixlore.dev>
In-Reply-To: <531328@nixpkgs.nixlore.dev>
References: <531328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531328#issuecomment-4754293512
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately, when rebuilds are > 1000 it _also_ means I do so without the merge queue, because of that failing CI job, IIRC...

No, it should be enough to dismiss the review.

We can have the best of both worlds if we introduce a postgresql-for-tests package that doesn't have to be updated regularly.
