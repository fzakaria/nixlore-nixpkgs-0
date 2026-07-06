From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs.pkgs.ghostel: add maintainer
Date: Mon, 06 Jul 2026 04:32:56 +0000
Message-ID: <538747.c4889103123@nixpkgs.nixlore.dev>
In-Reply-To: <538747@nixpkgs.nixlore.dev>
References: <538747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538747#issuecomment-4889103123
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, @rohan-datar. Thanks for stepping up!

There’s an issue with the subject line of your second commit, which is preventing the checks to complete. I just saw that the bot now provides a link to the relevant documentation, which is pretty cool:

https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions

also, for this case, this one (`pkgs`) applies:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions

This one explains why the linter is croacking.  The offending commit summary should have the structure `ghostel: <something something>`.

Checking the logs (with `git log --oneline | grep 'as maintainer'`) it can be seen that two forms are common:

`somepkg: add myself as maintainer`

and

`somepkg: add <somehandle> as maintainer`

pick the one you like more, and reword your commit accordingly. Then, `git --force-push` is your friend.

Again, thank you for stepping up, and welcome to the team!
