From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] harfbuzz: 13.2.1 -> 14.5.0
Date: Mon, 17 Aug 2026 17:45:47 +0000
Message-ID: <524641.c5318311974@nixpkgs.nixlore.dev>
In-Reply-To: <524641@nixpkgs.nixlore.dev>
References: <524641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524641#issuecomment-5318311974
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have on 02dc53337e20b5839f88649ffff8b75a52a5f4fb built:

- harfbuzz
- gtk3
- gtk4
- gimp
 
on successfully.
Gimp appears to work and render text fine.

nixpkgs-review appears to want to build a different commit/rev when I run it against this PR.
I don't really want to invest the compute time into building staging for these applactions again so that has to be enough.
