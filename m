From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module Feature Request: NixOS test `testScript` in a separate file
Date: Sun, 19 Jul 2026 22:34:41 +0000
Message-ID: <537565.c5017630584@nixpkgs.nixlore.dev>
In-Reply-To: <537565@nixpkgs.nixlore.dev>
References: <537565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/537565#issuecomment-5017630584
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is already possible with `builtins.readFile`:

 ```nix
   testScript = builtins.readFile ./test.py;
 ```
