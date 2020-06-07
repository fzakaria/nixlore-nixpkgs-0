From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Google Chrome complains that its SUID sandbox isn't configured correctly
Date: Sun, 07 Jun 2020 19:05:44 +0000
Message-ID: <89599.c640264543@nixpkgs.nixlore.dev>
In-Reply-To: <89599@nixpkgs.nixlore.dev>
References: <89599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89599#issuecomment-640264543
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A similar issue occurred here: https://github.com/NixOS/nixpkgs/issues/89482#issuecomment-639844325 - when unpacking from the deb the mode for the `chrome-sandbox` binary could not be set to `4755`. Also setting `suid` with `chmod` fails. I wonder if this is some deeper issue with Nix or stdenv...
