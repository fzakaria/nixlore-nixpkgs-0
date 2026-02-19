From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyaes: raise on default IV
Date: Thu, 19 Feb 2026 01:43:37 +0000
Message-ID: <491877.c3924197651@nixpkgs.nixlore.dev>
In-Reply-To: <491877@nixpkgs.nixlore.dev>
References: <491877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491877#issuecomment-3924197651
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, there are some consumers who explicitly provide an IV, so maybe the best thing we can do is provide a patch that raises instead of using a default IV.  But using a default IV can also be safe if you don't reuse it.
