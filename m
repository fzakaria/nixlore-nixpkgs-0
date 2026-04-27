From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: man-db/groff: manpages rendering much slower after recent nixpkgs bump
Date: Mon, 27 Apr 2026 11:03:57 +0000
Message-ID: <513348.c4326434102@nixpkgs.nixlore.dev>
In-Reply-To: <513348@nixpkgs.nixlore.dev>
References: <513348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513348#issuecomment-4326434102
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For what it's worth I've been running groff 1.24.1 on macOS aarch64 for quite some time now and have not noticed any performance regression.

I just want to confirm that I switched my darwin machine to 0726a0ecb6d4e08f6adced58726b95db924cef57 and I can reproduce a similar slowdown with `man 5 home-configuration.nix` from Home-Manager (not `man 5 configuration.nix` though, since nix-darwin manual is not big enough to cause the issue).

Now keep in mind that Home-Manager manual is still not as big as NixOS manual, so in this particular case the manpage shows in a few seconds instead of dozen of seconds. But it is still a regression compared to groff 1.23.0.
