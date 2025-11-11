From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/ghostunnel: Documentation rendering bug
Date: Tue, 11 Nov 2025 16:06:08 +0000
Message-ID: <432550.c3517636577@nixpkgs.nixlore.dev>
In-Reply-To: <432550@nixpkgs.nixlore.dev>
References: <432550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432550#issuecomment-3517636577
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> system.services.<name>.ghostunnel.package = <package>;

I quite like this, certainly in the context of the searchable options. It's crucial that it clearly displays the import that's required, but then it works well.

It does make the rule to have a prefix something like `ghostunnel` a hard requirement rather than a convention.
Otherwise we can't tell from the "path" what it is, and we'd get ambiguities.
That's significant, but I think it's ok.

Should we then duplicate these for users services though?

Maybe the real answer is: this is a different module class that's not NixOS, and we create a separate page and search.nixos.org tab for it.

Creating a new page in the manual seems easy enough; have done that before.
