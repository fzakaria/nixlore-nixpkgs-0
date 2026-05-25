From: "keegancsmith" <keegancsmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amp-cli: fix build on darwin
Date: Mon, 25 May 2026 07:27:44 +0000
Message-ID: <523458.c4532396436@nixpkgs.nixlore.dev>
In-Reply-To: <523458@nixpkgs.nixlore.dev>
References: <523458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523458#issuecomment-4532396436
X-GitHub-Login: keegancsmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On a related note, I don't understand why things were the way before (beyond that they were copied [from bun](https://github.com/NixOS/nixpkgs/blob/55532ed09e74a950eb4bf1390cdc5e9d4549f2fb/pkgs/by-name/bu/bun/package.nix#L55-L61); why are things that way there?). I don't know if postInstall is semantically (in)appropriate for this.

We try and make things point back into nix managed libraries. I don't know enough about darwin, but I think for darwin for some things we _have_ to used the system shared libraries.
