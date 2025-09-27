From: "miangraham" <miangraham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools: pullImage of nixos/nix 2.28.5 or later fails with "not allowed to refer to other store paths"
Date: Sat, 27 Sep 2025 10:11:42 +0000
Message-ID: <445481.c3341472422@nixpkgs.nixlore.dev>
In-Reply-To: <445481@nixpkgs.nixlore.dev>
References: <445481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445481#issuecomment-3341472422
X-GitHub-Login: miangraham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xokdvium Yes, I was able to get to that as a workaround after some digging based on the error message. Good to have the confirmation, thanks.

Do you know whether the result of `pullImage` normally wants references to stick around for some reason that's keeping it from applying the same across the board?
