From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ankiAddons.syntax-highlighting: init at version 2.0.2
Date: Tue, 13 Jan 2026 17:31:47 +0000
Message-ID: <477596.c3745561655@nixpkgs.nixlore.dev>
In-Reply-To: <477596@nixpkgs.nixlore.dev>
References: <477596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477596#issuecomment-3745561655
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following works for me:

```
nixpkgs $ gh co "https://github.com/NixOS/nixpkgs/pull/477596"
nixpkgs $ nix-build -o anki --expr 'with import ./. {}; anki.withAddons [ ankiAddons.syntax-highlighting-ng ]'
nixpkgs $ ./anki/bin/anki
```
([`gh`](https://cli.github.com/) is just there to check out your branch, which presumably you've already got handy)

and then the addon shows up in the addon UI, and when I add a card, there's the language highlighting option.
