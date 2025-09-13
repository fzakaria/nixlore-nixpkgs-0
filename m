From: "kevinholtkamp" <kevinholtkamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Steam updates at startup, "Could not start dynamically linked executable" when starting game
Date: Sat, 13 Sep 2025 12:59:12 +0000
Message-ID: <442573.c3288324999@nixpkgs.nixlore.dev>
In-Reply-To: <442573@nixpkgs.nixlore.dev>
References: <442573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442573#issuecomment-3288324999
X-GitHub-Login: kevinholtkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the issue, as usual my stupidity:

The drive where the game is stored was mounted in RO, I assume the current Linux Runtime needs the game files to be RW.

Although I am still confued as to why I get the "dynamically linked executable" error when trying to launch the game through the terminal
