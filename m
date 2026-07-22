From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/67] gtk-engine-murrine: drop with all themes
Date: Wed, 22 Jul 2026 18:13:57 +0000
Message-ID: <544598.c5049772259@nixpkgs.nixlore.dev>
In-Reply-To: <544598@nixpkgs.nixlore.dev>
References: <544598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544598#issuecomment-5049772259
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How many of these themes would continue to work if `gtk-engine-murrine` was just removed from their inputs and/or trivially patched out?

This is where the ping-ing maintainers part comes in. (Manually done in the PR description, since the count exceeds 15.) Many of these are active maintainers. If they can save the theme they maintain, possibly others they're interested in, these themes don't have to be removed. If many themes were saved or easily savable, this removal would be worth reconsidering.

And in any case, no code is lost, we could easily pick a revert of a removal if a theme is to be saved later on.
