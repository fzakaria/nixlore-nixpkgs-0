From: "criena" <criena@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: roundcube: extra plugins aren't integrated properly
Date: Sun, 21 Dec 2025 18:35:14 +0000
Message-ID: <468713.c3679278079@nixpkgs.nixlore.dev>
In-Reply-To: <468713@nixpkgs.nixlore.dev>
References: <468713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468713#issuecomment-3679278079
X-GitHub-Login: criena
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> First of all, please do not use quotes for pasting code, but markdown fences (i.e. three backticks). This is hardly readable without the correct indentation.

Sorry for that. I fixed it!

My first guess were the soft links for public_html and the plugins directory therein. From the diff, I understand that a real directory is now being created for public_html (and therefore the soft link for plugins should also lead to the correct directory). So it should be fixed... No clue at the moment.
