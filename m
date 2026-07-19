From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libertinus: use installFonts
Date: Sun, 19 Jul 2026 07:23:22 +0000
Message-ID: <515634.c5014851531@nixpkgs.nixlore.dev>
In-Reply-To: <515634@nixpkgs.nixlore.dev>
References: <515634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515634#issuecomment-5014851531
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> its filename as opposed to just by name, so you can write \setmathfont{LibertinusMath-Regular.otf}

Yes, using filenames allows you to pick a specific format, but it's rather annoying when variants (weight, italic, math, etc.) are stored in different files and you have to specify each one.

> I really don't love the idea of splitting outputs a bunch, since it makes the general use case more annoying.

Even for uses outside LaTeX, does TrueType provide something that OpenType can't? Otherwise they're redundant.
