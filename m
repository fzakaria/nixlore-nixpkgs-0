From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/mpd: don't make db_file mandatory
Date: Sun, 01 Feb 2026 09:57:34 +0000
Message-ID: <485726.c3830768245@nixpkgs.nixlore.dev>
In-Reply-To: <485726@nixpkgs.nixlore.dev>
References: <485726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485726#issuecomment-3830768245
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sorry about that. [Upstream's docs](https://mpd.readthedocs.io/en/stable/mpd.conf.5.html#confval-db_file) don't mention that not setting this option changes the behavior in a legitimate way. Documenting this on our side would be nice as an addition to this PR:

- https://github.com/NixOS/nixpkgs/pull/485884
