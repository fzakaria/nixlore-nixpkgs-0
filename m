From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chez: unconditional runtime crash on Darwin architectures
Date: Mon, 13 Oct 2025 00:30:10 +0000
Message-ID: <451203.c3395521602@nixpkgs.nixlore.dev>
In-Reply-To: <451203@nixpkgs.nixlore.dev>
References: <451203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451203#issuecomment-3395521602
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error changes to indicate the flag had an impact but otherwise it is the same exception unfortunately.
```
matt: ~/staging/nixpkgs (chezDarwin) $ nix run .#chez
cannot find compatible scheme.boot in search path
  "/nix/store/82a7w9j5yn471cbhxmzxx0wxb846sc4f-chez-scheme-10.2.0/lib/csv%v/%m"
zsh: abort      nix run .#chez
```
