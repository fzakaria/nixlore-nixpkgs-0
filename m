From: "csarn" <csarn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: solaar
Date: Sun, 18 Oct 2026 08:24:41 +0000
Message-ID: <575418.c6247606202@nixpkgs.nixlore.dev>
In-Reply-To: <575418@nixpkgs.nixlore.dev>
References: <575418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575418#issuecomment-6247606202
X-GitHub-Login: csarn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same error here. My first thought was that maybe testing stuff like desktop notifications won't work in the nix sandbox, but my currently installed version is also 1.1.19, which already had those tests, so possibly a real regression in nix?
`solaar` also gets selected by
```nix
hardware.logitech.wireless.enableGraphical = true;
```
So even configs that don't explicitly mention `solaar` are affectected (I was happy I had a comment mentioning "solaar" above that line)
