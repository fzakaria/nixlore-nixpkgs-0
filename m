From: "GabrielDougherty" <GabrielDougherty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zmx: 0.6.0 -> 0.7.0
Date: Thu, 06 Aug 2026 01:03:33 +0000
Message-ID: <549665.c5199205557@nixpkgs.nixlore.dev>
In-Reply-To: <549665@nixpkgs.nixlore.dev>
References: <549665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549665#issuecomment-5199205557
X-GitHub-Login: GabrielDougherty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On linux:
```
[nix-shell:~/.cache/nixpkgs-review/pr-549665-6]$ results/zmx-x86_64-linux/bin/zmx -h
zmx - session persistence for terminal processes

Usage: zmx <command> [args...]

Commands:
  [a]ttach <name> [command...]             Attach to session, creating if needed
  [r]un <name> [-d] [command...]           Send command without attaching
  [s]end <name> <text...>                  Send raw input to session PTY
  ```
