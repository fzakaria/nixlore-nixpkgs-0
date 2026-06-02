From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bugwarrior: Transient dependency on taskwarrior2 via taskw breaks interaction with tasks
Date: Tue, 02 Jun 2026 16:13:27 +0000
Message-ID: <527137.c4604361104@nixpkgs.nixlore.dev>
In-Reply-To: <527137@nixpkgs.nixlore.dev>
References: <527137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527137#issuecomment-4604361104
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would be in favor of changing taskw's default input to taskwarrior3 which would resolve this. Any opposition @nbp?

A little context which may be relevant -- as the primary upstream bugwarrior maintainer I've been lazy about pushing this in nixpkgs in part because we plan to drop taskw as a hard dependency in favor of using the taskwarrior3 backend (taskchampion) directly. I would estimate this will be released in the next year. At that point taskw will probably only be useful for folks who want to continue using taskwarrior2.
