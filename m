From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnutar: enable strictDeps, cleanup
Date: Wed, 25 Mar 2026 17:47:54 +0000
Message-ID: <503199.c4128541804@nixpkgs.nixlore.dev>
In-Reply-To: <503199@nixpkgs.nixlore.dev>
References: <503199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503199#issuecomment-4128541804
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'd like clarification on the removal of the line in the stdenv.
> 
> Without removing it, nixpkgs-vet would fail.

Weird. Add it as a separate (first in the series) commit then?
