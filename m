From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ppx_regexp: init at 0.5.1
Date: Wed, 25 Feb 2026 14:16:31 +0000
Message-ID: <474701.c3959561773@nixpkgs.nixlore.dev>
In-Reply-To: <474701@nixpkgs.nixlore.dev>
References: <474701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474701#issuecomment-3959561773
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fails to build (with OCaml 5.4):

~~~
> File "ppx_regexp/regexp.ml", line 114, characters 41-45:
> 114 |     scan_longident_cont (Longident.Ldot (lidr, idr)) j
>                                                ^^^^
> Error: The value lidr has type Longident.t
>        but an expression was expected of type Longident.t Location.loc
~~~
