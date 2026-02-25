From: "vog" <vog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ppx_mikmatch: init at 1.3
Date: Wed, 25 Feb 2026 09:35:00 +0000
Message-ID: <474702.c3957972355@nixpkgs.nixlore.dev>
In-Reply-To: <474702@nixpkgs.nixlore.dev>
References: <474702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474702#issuecomment-3957972355
X-GitHub-Login: vog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also personally prefer to have empty lines between attributes passed to `buildDunePackage`. Kind of clustering attributes that belong together semantically. e.g. between `doCheck` and `checkInputs` I wouldn't put a whitespace but between `src` and `buildInputs` I certainly would. You will see that style all over nixpkgs.

Fixed.
