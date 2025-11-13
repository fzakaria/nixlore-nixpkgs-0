From: "daylinmorgan" <daylinmorgan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Nim Programing Language
Date: Thu, 13 Nov 2025 17:09:15 +0000
Message-ID: <460877.c3528829531@nixpkgs.nixlore.dev>
In-Reply-To: <460877@nixpkgs.nixlore.dev>
References: <460877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/460877#issuecomment-3528829531
X-GitHub-Login: daylinmorgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nim BDFL says the "LTS" release is 2.2.X

So following discussion in Nim community channels I think the path forward would be to either remove nim1 (and either update or remove the 1-2 packages that actively depend on it) Or just kick the can down the road an remove it later but keep it as `nim1`. But I imagine the refactoring you plan to do will be much simpler if you aren't handling different versions. 

If folks *really* want a nim 1.6 packaged for nix it's straightforward enough to obtain from an old `nixpkgs` release or to repackage from the existing derivation.
