From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/polkit: modernize, make pkexec wrapper opt-in
Date: Thu, 11 Jun 2026 20:10:40 +0000
Message-ID: <530106.c4684531787@nixpkgs.nixlore.dev>
In-Reply-To: <530106@nixpkgs.nixlore.dev>
References: <530106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530106#issuecomment-4684531787
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/a04cdfd12c383a79531ab6a537af1262e5f2d7ac/nixos/tests/lomiri.nix#L670-L672

So turns out lomiri expects `pkexec`, but it should work to just replace this by `run0` (which also spawns a polkit agent window thingy)

Edit: oops, seems i was a second later than the push with that
