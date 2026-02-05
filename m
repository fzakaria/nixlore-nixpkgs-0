From: "cromachina" <cromachina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: poedit
Date: Thu, 05 Feb 2026 01:20:54 +0000
Message-ID: <480007.c3850561483@nixpkgs.nixlore.dev>
In-Reply-To: <480007@nixpkgs.nixlore.dev>
References: <480007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480007#issuecomment-3850561483
X-GitHub-Login: cromachina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Out of curiosity, I tried to override boost to the next version up and it seems to have worked, for example:
```nix
environment.systemPackages = with pkgs;
[
  (poedit.override { boost = boost188; })
];
```
