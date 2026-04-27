From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: man-db/groff: manpages rendering much slower after recent nixpkgs bump
Date: Mon, 27 Apr 2026 22:35:25 +0000
Message-ID: <513348.c4330948622@nixpkgs.nixlore.dev>
In-Reply-To: <513348@nixpkgs.nixlore.dev>
References: <513348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513348#issuecomment-4330948622
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My intent in mentioning the possiblity of a split configuration.nix was merely to offer an alternative path, that exists today for other "large" manpages that are smaller than configuration.nix by a factor of about 12 (zshall ~30k lines, configuration.nix ~378k lines).

It doesn't help this particular problem though. The only reason I use configuration.nix manpage is because it lists all options and it is fast, if this gets split to make it faster to load because it is big it doesn't really help.

> What kind of flag to you have in mind to address this?

I am assuming that there is a way to revert to the previous behavior. If there is not maybe we should consider reverting the bump instead.
