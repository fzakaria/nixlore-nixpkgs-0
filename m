From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lets use the new `installFonts` hook
Date: Thu, 22 Oct 2026 01:45:14 +0000
Message-ID: <495640.c6330673900@nixpkgs.nixlore.dev>
In-Reply-To: <495640@nixpkgs.nixlore.dev>
References: <495640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495640#issuecomment-6330673900
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In theory perhaps, but in practice I think it is fairly unlikely, since most fonts include the family name in the filenames. If we think it's needed though, we could make an attribute to have them placed in a folder (probably we could just default to use pname for the folder name by default)

`fontsInSubdir = true;` or something

That's only a couple of lines of bash at most, so mostly trivial if we want it.
