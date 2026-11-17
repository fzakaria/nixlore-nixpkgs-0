From: "Krutonium" <Krutonium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: extest: Is built as a 32b binary, but Steam is now 64b
Date: Tue, 17 Nov 2026 20:42:34 +0000
Message-ID: <587088.c6960438748@nixpkgs.nixlore.dev>
In-Reply-To: <587088@nixpkgs.nixlore.dev>
References: <587088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/587088#issuecomment-6960438748
X-GitHub-Login: Krutonium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want to use it right now, this is what I did:
```
      nixpkgs.overlays = [
        (final: prev: {
          extest = mv.tip.extest; # Replace this with your import for `unstable` or whatever you're using. I'm using Multiverse here.
        })
      ];
```
