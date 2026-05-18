From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmoji-color,openmoji-black: use installFonts hook
Date: Mon, 18 May 2026 20:44:30 +0000
Message-ID: <520425.c4482002853@nixpkgs.nixlore.dev>
In-Reply-To: <520425@nixpkgs.nixlore.dev>
References: <520425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520425#issuecomment-4482002853
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> First of all it's not building and I will do this change when I fix the building problem. I think it's something to do with the installFonts hook. 

acid-bong's review almost certainly has the solution, it is not an issue with the hook. `install` is correctly letting you know that the prebuilt and freshly built files have overlapping filenames.

you'll also need to change "webfonts" to "webfont" in the outputs
