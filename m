From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/modules/services/security/tor.nix: doesn't allow providing several `Bridge` lines
Date: Wed, 27 Aug 2025 18:21:09 +0000
Message-ID: <435556.c3229261241@nixpkgs.nixlore.dev>
In-Reply-To: <435556@nixpkgs.nixlore.dev>
References: <435556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435556#issuecomment-3229261241
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found out that there is actually a way to do what I want

```
Bridge = [
   'string 1'
   'string 2'
];

#instead of

Bridge = 'string 1';
Bridge = 'string2';
```
