From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: paratype fonts
Date: Mon, 22 Dec 2025 00:39:05 +0000
Message-ID: <473042.c3679821976@nixpkgs.nixlore.dev>
In-Reply-To: <473042@nixpkgs.nixlore.dev>
References: <473042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473042#issuecomment-3679821976
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like they could be downloaded from the website in theory, but even that url doesn't seem to work on its own, it seems to have some sort of token built into the http request.
https://www.paratype.com/fonts/pt/pt-serif
https://www.paratype.com/fonts/pt/pt-sans
https://www.paratype.com/fonts/pt/pt-mono

These are OFL licensed on google fonts, but iirc there's not a great way to get individual stable google font urls. We could package from https://www.1001fonts.com/pt-sans-font.html and so on quite easily though, under the same Paratype free license the package already had.
