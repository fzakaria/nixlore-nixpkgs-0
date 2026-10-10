From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/tests: implement X11 for nspawn; nixos/tests/firefox*: migrate to nspawn
Date: Sat, 10 Oct 2026 00:34:20 +0000
Message-ID: <543078.c6091669457@nixpkgs.nixlore.dev>
In-Reply-To: <543078@nixpkgs.nixlore.dev>
References: <543078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543078#issuecomment-6091669457
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. I'll see if I feel confident to yolo it without another round.

Fun fact: the Firefox Remove button not recognized is actually a regression in Firefox 157.x where they changed rendering path just enough to push Tesseract mode 11 we use into not being able to recognize the text. (Mode 12 works.) I've seen this failure and was going to look into fixing it, but didn't want to mix it in here. - and I am not sure a proper fix is just flipping from 11 to 12 for all tests, or we need to run Tesseract for multiple modes at once.
