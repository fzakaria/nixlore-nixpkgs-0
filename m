From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/crowdsec: use full grep path
Date: Wed, 17 Sep 2025 13:16:00 +0000
Message-ID: <443167.c3302971952@nixpkgs.nixlore.dev>
In-Reply-To: <443167@nixpkgs.nixlore.dev>
References: <443167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443167#issuecomment-3302971952
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, after a quick test with `nix repl`:
```nix
nix-repl> {}.a == null
error: attribute 'a' missing
       at «string»:1:1:
            1| {}.a == null
             | ^
```
If I'm not mistaken, that's the issue what you mean, right? I'm currently not able to test it out https://tornaxo7.de/emojis/hideThePain.png
