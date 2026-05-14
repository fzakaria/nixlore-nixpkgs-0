From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Modular services tracking
Date: Thu, 14 May 2026 20:12:41 +0000
Message-ID: <428084.c4454351286@nixpkgs.nixlore.dev>
In-Reply-To: <428084@nixpkgs.nixlore.dev>
References: <428084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428084#issuecomment-4454351286
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And I must say, e.g. this `_class = ""` stuff in [nixos search](https://search.nixos.org/options?channel=25.11&query=services#show=option%253Aservices.SystemdJournal2Gelf.enable) that has no meaning except in the context of modular services gives me "it's 2020 and half-baked flakes are being added everywhere"-vibes.

huh, these are a way to type modules so one type can't import different types, what's specific to modular services about that? i mostly put them there as good practice to better clarify what goes where, particularly now the option search covers three categories rather than one. to be fair, the categories used to not be separated, so that maybe contributed as well. if people dislike them we can remove them again.

> maybe it should be in a separate nixos search instance

well it is in a separate tab now

> this is very concerning. if someone doesn't want to write a nixos module at all they should provide that out of tree in their own repo. i 100% agree with you here.

hm, i maybe felt different in this case.

nixos just so happened to live in the nixpkgs repo. however, nixos is technically just one consumer - of lib, of packages, and their modules (currently: modular services).

isn't people contributing what they want how open source works? why would it be on them to instead contribute what someone else might have wanted, if the contribution is in-scope and independently usable?
