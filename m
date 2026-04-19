From: "S0AndS0" <S0AndS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prettier: 3.6.2 -. 3.8.1
Date: Sun, 19 Apr 2026 16:24:21 +0000
Message-ID: <490347.c4276323210@nixpkgs.nixlore.dev>
In-Reply-To: <490347@nixpkgs.nixlore.dev>
References: <490347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490347#issuecomment-4276323210
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There's a TODO comment there which should probably be resolved first. Feel free to just delete those lines if you want the rest to be included as-is.

Ah, yeah x-)  I've it removed for a future dev to stumble upon

> I can't see a reference to prettier-oxc-wasm-parser. Is it picked up by something dynamically, or am I missing something? Does it actually need to be part of the update?

It is currently defined at [package.nix:77](https://github.com/S0AndS0/nixpkgs/blob/00ba565cd92dc30edf65cdbe28603bf5d836ee8a/pkgs/by-name/pr/prettier/package.nix#L77)

> I would suggest that you just take what you need from my simple PR and incorporate that into a new PR.

Groovy, consider it submitted :-)
