From: "NickLarsenNZ" <NickLarsenNZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vcv-rack: no text, modules
Date: Fri, 27 Feb 2026 19:41:14 +0000
Message-ID: <489796.c3974738614@nixpkgs.nixlore.dev>
In-Reply-To: <489796@nixpkgs.nixlore.dev>
References: <489796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489796#issuecomment-3974738614
X-GitHub-Login: NickLarsenNZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly, this works for me:

```sh
NIXPKGS_ALLOW_UNFREE=1 nix run github:nixos/nixpkgs/nixos-25.05#vcv-rack --impure
```
