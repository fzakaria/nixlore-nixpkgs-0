From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Merge haskell-updates into staging-next or master
Date: Mon, 21 Jul 2025 13:59:20 +0000
Message-ID: <427145.c3096900968@nixpkgs.nixlore.dev>
In-Reply-To: <427145@nixpkgs.nixlore.dev>
References: <427145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427145#issuecomment-3096900968
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think a combination of:
- merging either merge-base(master/staging-next) or staging-next into haskell-updates, depending on where in the staging cycle we are,
- and merging haskell-updates *into* staging-next

could work.

It would be hard to put into code for the periodic merge, though.
