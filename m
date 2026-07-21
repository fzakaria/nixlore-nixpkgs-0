From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] installFonts: split truetype output
Date: Tue, 21 Jul 2026 06:43:50 +0000
Message-ID: <543660.c5030943726@nixpkgs.nixlore.dev>
In-Reply-To: <543660@nixpkgs.nixlore.dev>
References: <543660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543660#issuecomment-5030943726
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fedora's packaging guidelines suggest something like this is a good idea, I suppose I can be convinced: https://fedoraproject.org/wiki/Choosing_the_right_font_format_to_package

I still hesitate to split out other formats, but I think since truetype is the one most likely to be doubling up, then I'm good with it.
