From: "BrockoliniMorgan" <BrockoliniMorgan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenvAdapters.withCFlags: Passes unsupported arguments to bootstrapped gcc
Date: Fri, 13 Nov 2026 17:06:31 +0000
Message-ID: <587730.c6859662189@nixpkgs.nixlore.dev>
In-Reply-To: <587730@nixpkgs.nixlore.dev>
References: <587730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/587730#issuecomment-6859662189
X-GitHub-Login: BrockoliniMorgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the responses. I was intending to use this to override specific packages - like using pkgsStatic to override some regular packages. Seems like it will be a fun project lol
I'll close this issue, but I thought I should let you know that the documenting comment for withCFlags shows an example of overlaying the entire nixpkgs 
https://github.com/NixOS/nixpkgs/blob/f5f836cd2251c9a08f247d79eb15f91a3ee55f91/pkgs/stdenv/adapters.nix#L414
```    Example:
      nixpkgs.overlays = [
        (self: super: {
          stdenv = super.withCFlags [ "-funroll-loops" "-O3" ] super.stdenv;
        })
      ];
```
Might be worth a fixup idk
Thanks again :)
