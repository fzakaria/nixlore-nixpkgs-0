From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-unwrapped: Add "nlsSupport" option
Date: Wed, 29 Oct 2025 19:31:34 +0000
Message-ID: <435712.c3463499568@nixpkgs.nixlore.dev>
In-Reply-To: <435712@nixpkgs.nixlore.dev>
References: <435712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435712#issuecomment-3463499568
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd ask the opposite question -- what are downsides?

Added complexity and that we don't test those options well when updating the package. 

> I don't think it is too opinionated, since upstream supports it.

Generally we don't want to collect all possible flags as inputs. For that overlays exactly exist, so that people with very specific needs can do everything without making the general package overly complex.

> My idea of opinionated is something like [that](https://packages.debian.org/sid/amd64/dwm/filelist), when Debian package installs build than happens to be the preference of the distribution maintainer.

I don't understand that part.
