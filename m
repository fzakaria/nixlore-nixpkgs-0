From: "skiinganchor" <skiinganchor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgresql: not possible to upgrade from postgres 16 to 17 (new default on NixOS 25.11)
Date: Mon, 05 Jan 2026 15:32:04 +0000
Message-ID: <476263.c3710915425@nixpkgs.nixlore.dev>
In-Reply-To: <476263@nixpkgs.nixlore.dev>
References: <476263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476263#issuecomment-3710915425
X-GitHub-Login: skiinganchor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bstanderline you are correct, and I did not expect Nix to handle the migration of data. I created this issue because I followed the [migration documentation instructions](https://wiki.nixos.org/wiki/PostgreSQL#Major_upgrades) and it does not work, so I had to pin my postgres version to an older version (16) since I was not able to make it work on the new default version of NixOS 25.11. I believe something else is missing there.
