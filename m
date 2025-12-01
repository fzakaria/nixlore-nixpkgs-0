From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nim: huge refactor of versioning
Date: Mon, 01 Dec 2025 19:31:29 +0000
Message-ID: <461756.c3598506367@nixpkgs.nixlore.dev>
In-Reply-To: <461756@nixpkgs.nixlore.dev>
References: <461756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461756#issuecomment-3598506367
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe `nim_builder` should still be in `depsBuildBuild` - I'd have to double check the code for that, but moving it around seems wrong.

Also IMO it should be moved back down to where it was originally, rather than in `baseAttrs` or `passthru` - I think it would be odd to be able to remove `nim` entirely from the nim builder (and worst case we have other ways to do that?)
