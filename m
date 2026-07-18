From: "njvdnbus" <njvdnbus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: add documentation for writers
Date: Sat, 18 Jul 2026 13:17:11 +0000
Message-ID: <543177.c5011397960@nixpkgs.nixlore.dev>
In-Reply-To: <543177@nixpkgs.nixlore.dev>
References: <543177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543177#issuecomment-5011397960
X-GitHub-Login: njvdnbus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I checked where `pkgs.writers` is defined, and from both the source and the REPL output, `pkgs.writers` is an attribute set with many language-specific writers (bash, lua, ruby, rust, etc.), **not only Python**.
> 
> However, the very first line currently says that "_The pkgs.writers helpers let you write a small Python script...+", which sounds like `pkgs.writers` is mainly Python-oriented.
> 
> Could you clarify the intended scope ?


Thanks a lot for getting back to me this fast!
I agree with the fact that the functionality can be used with different languages as well.

As the issue https://github.com/NixOS/nixpkgs/issues/89759 was heavily focussed on the python use-case, I focussed on in this small section. I've kept the python example as that seemed to be the part where people are most interested in, but I've updated the introduction and added a new section for the other supported languages:

https://github.com/NixOS/nixpkgs/pull/543177/changes/d6f4fb2ea678975d7d40c36e799604daed0599e2
