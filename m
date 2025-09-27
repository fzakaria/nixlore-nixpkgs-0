From: "AiyionPrime" <AiyionPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: uradvd: wrong pname is exported in packages.json.br
Date: Sat, 27 Sep 2025 15:10:19 +0000
Message-ID: <446641.c3341848013@nixpkgs.nixlore.dev>
In-Reply-To: <446641@nixpkgs.nixlore.dev>
References: <446641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446641#issuecomment-3341848013
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect this piece of code.
But I stumbled across it randomly, not by tracing.

https://github.com/NixOS/nix/blob/master/src/libstore/names.cc#L18-L35
