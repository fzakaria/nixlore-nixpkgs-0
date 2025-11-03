From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] aliases: adjust warnings
Date: Mon, 03 Nov 2025 19:57:53 +0000
Message-ID: <456527.c3482300960@nixpkgs.nixlore.dev>
In-Reply-To: <456527@nixpkgs.nixlore.dev>
References: <456527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456527#issuecomment-3482300960
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fair. I can make a new issue - I just think that in a flakey world, `pkgs.system` is specifically meaningful ([15.4k uses](https://github.com/search?type=code&q=lang:nix+NOT+is:fork+%24%7Bpkgs.system%7D)!), and we should be wary of turning this into a `throw` unless we're absolutely sure it's the right decision.
