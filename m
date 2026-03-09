From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bash-language-server: doesn't provide formatting
Date: Mon, 09 Mar 2026 15:26:31 +0000
Message-ID: <498184.c4024586623@nixpkgs.nixlore.dev>
In-Reply-To: <498184@nixpkgs.nixlore.dev>
References: <498184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498184#issuecomment-4024586623
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Why not add `shfmt` yourself to your `$PATH`?
> 
> This package already includes `shellcheck` which is also optional, so I thought it should include shfmt as well

OK I see now, I didn't know `shellcheck` was considered optional too. However, I tend to keep things as they are, since it seems to me the functionality that will be missing if `shellcheck` will not be included, is much more substantial IMO.
