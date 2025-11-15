From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package groff does not include pdfroff
Date: Sat, 15 Nov 2025 09:31:09 +0000
Message-ID: <461558.c3536251371@nixpkgs.nixlore.dev>
In-Reply-To: <461558@nixpkgs.nixlore.dev>
References: <461558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461558#issuecomment-3536251371
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

?

```
$ nix shell nixpkgs#groff

$ pdfroff --version
GNU pdfroff (groff) version 1.23.0

GNU groff version 1.23.0
Copyright (C) 2022 Free Software Foundation, Inc.
GNU groff comes with ABSOLUTELY NO WARRANTY.
You may redistribute copies of groff and its subprograms
under the terms of the GNU General Public License.
For more information about these matters, see the file
named COPYING.

called subprograms:

GNU grops (groff) version 1.23.0
GNU troff (groff) version 1.23.0
```
