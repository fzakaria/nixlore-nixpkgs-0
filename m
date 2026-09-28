From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl_3: remove as end of life
Date: Mon, 28 Sep 2026 10:19:57 +0000
Message-ID: <564269.c5868006750@nixpkgs.nixlore.dev>
In-Reply-To: <564269@nixpkgs.nixlore.dev>
References: <564269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564269#issuecomment-5868006750
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Could you split the treewide and openssl_3 removal into two commits?
> 
> Why?

I am used to separating treewide migrations and dropping packages, mainly to make the history of other files easier to understand (i.e. seeing `package-a: remove` in the history of `package-b` is less clear to me than `treewide: migrate usages of package-a`)

Edit: at the same time, I don't see this as a blocker as there is no clear guideline afaik
