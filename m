From: "kryzar" <kryzar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sage: requireSageTests defaults to true, forcing sage-tests builds
Date: Wed, 01 Jul 2026 18:42:55 +0000
Message-ID: <536700.c4859022896@nixpkgs.nixlore.dev>
In-Reply-To: <536700@nixpkgs.nixlore.dev>
References: <536700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536700#issuecomment-4859022896
X-GitHub-Login: kryzar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Isn't the quick and easy way `sage.override { requireSageTests = false; }`?

Oh, I wasn't aware (new to Nix/NixOS). Thank you very much.

I install sage only on my home user space with `programs.sage.enable = True` in Home Manager. Do you know how to apply that there also? Sorry if it is a stupid question.

> Experienced users can say "OK, I'm fine with a broken Sage" by using the override I mentioned above, but I don't want to ship a silently broken Sage to unsuspecting users.

That's fair, but I feel the current failures are only caught if the user reads the relevant parts of the log (which is thousands of lines long) and does not ignore them no? That's not silent but it's not very vocal either, I believe...
