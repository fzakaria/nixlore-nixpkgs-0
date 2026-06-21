From: "marijanp" <marijanp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildDunePackage: the OCaml compiler is being detected as a runtime dependency for some packages
Date: Sun, 21 Jun 2026 19:20:30 +0000
Message-ID: <484653.c4763029170@nixpkgs.nixlore.dev>
In-Reply-To: <484653@nixpkgs.nixlore.dev>
References: <484653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484653#issuecomment-4763029170
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This is why I asked specifically about **libraries**. Is your binary dynamically loading the `eio` library?
> 
> Not to my knowledge, I expect it to be statically linked.

@vbgl I have to correct myself here: it is dynamically loading `eio`. I was saying statically linked here because Nix is patching in the store-paths, which is conceptually like static linking to me.
