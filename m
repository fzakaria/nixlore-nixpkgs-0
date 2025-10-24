From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos-rebuild-ng: support using nix-output-monitor
Date: Fri, 24 Oct 2025 23:11:16 +0000
Message-ID: <455383.c3445183487@nixpkgs.nixlore.dev>
In-Reply-To: <455383@nixpkgs.nixlore.dev>
References: <455383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455383#issuecomment-3445183487
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, let's definitely do that. How about here? I'm also available on Matrix, but for these sorts of discussions I prefer GitHub.

Since I think this will need some back and forth I think Matrix will work better. But as a general feedback:

- Avoid patching code that is already in nixpkgs tree, this is why the `constants.py` file is that way and unless there is a better solution I would prefer to keep it as-is
- I prefer to use the Python wrapper to set the PATH for external programs instead of setting the full path for each program
- Either implement a new feature or refactor, don't do both in the same PR

I think this should be enough for now, but if you want I can do a proper review tomorrow.
