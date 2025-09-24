From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/i18n: Can't set default locale
Date: Wed, 24 Sep 2025 02:17:52 +0000
Message-ID: <445666.c3326196986@nixpkgs.nixlore.dev>
In-Reply-To: <445666@nixpkgs.nixlore.dev>
References: <445666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445666#issuecomment-3326196986
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, this is [an old issue](https://github.com/NixOS/nixpkgs/issues/404758#issuecomment-2856750625) at this point. The module tries to do too much; I'd love to rewrite it but there's always 20 other oceans to boil....


Anyway, `i18n.defaultLocale = "eo";` should work. Builds fine for me. What behaviour are you seeing?
