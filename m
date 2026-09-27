From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc/readme: Clarify variable literals
Date: Sun, 27 Sep 2026 11:16:59 +0000
Message-ID: <567409.rc4115125036@nixpkgs.nixlore.dev>
In-Reply-To: <567409.rc4115099914@nixpkgs.nixlore.dev>
References: <567409@nixpkgs.nixlore.dev> <567409.rc4115099914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567409#discussion_r4115125036
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/README.md b/doc/README.md
> @@ -133,13 +133,11 @@ A few markups for other kinds of literals are also available:
> [...]
> +- `` {var}`pkgs` ``
> 
> -These literal kinds are used mostly in NixOS option documentation.
> +The values will be formatted as inline ``` elements.
> 
> -This syntax is taken from [MyST](https://myst-parser.readthedocs.io/en/latest/syntax/syntax.html#roles-an-in-line-extension-point).
> -Though, the feature originates from [reStructuredText](https://www.sphinx-doc.org/en/master/usage/restructuredtext/roles.html#role-manpage) with slightly different syntax.
> -They are handled by `myst_role` defined per renderer.

I had a chat with someone else, I believe @hsjobeki, who agreed that this context is unnecessary for writing documentation.
