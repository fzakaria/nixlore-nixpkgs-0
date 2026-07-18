From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: add documentation for writers
Date: Sat, 18 Jul 2026 11:58:01 +0000
Message-ID: <543177.c5011162086@nixpkgs.nixlore.dev>
In-Reply-To: <543177@nixpkgs.nixlore.dev>
References: <543177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543177#issuecomment-5011162086
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

Thanks for your first PR :)

The NixOS project definitely needs more help on documentation, so this is appreciated. I have one question about the scope of this new chapter.

I checked where `pkgs.writers` is defined, and from both the source and the REPL output, `pkgs.writers` is an attribute set with many language-specific writers (bash, lua, ruby, rust, etc.), **not only Python**.

However, the very first line currently says that "_The pkgs.writers helpers let you write a small Python script...+", which sounds like `pkgs.writers` is mainly Python-oriented.

Could you clarify the intended scope ?
- If this chapter is specifically about Python writers, maybe say that explicitly in the intro (for example: "This chapter documents the Python writers under `pkgs.writers`").
- If the intent is to document `pkgs.writers` more broadly, maybe add a short overview of the non-Python writers too.

Thanks again for the contribution.
