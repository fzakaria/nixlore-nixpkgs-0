From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 9router: init at 0.5.75
Date: Thu, 10 Sep 2026 13:34:24 +0000
Message-ID: <516830.c5619540373@nixpkgs.nixlore.dev>
In-Reply-To: <516830@nixpkgs.nixlore.dev>
References: <516830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516830#issuecomment-5619540373
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried the build locally with some smoke tests.
```
[nix-shell:~/.cache/nixpkgs-review/pr-516830-1]$ ./results/_9router-x86_64-linux/bin/9router --help

Usage: 9router [options]

Options:
  -p, --port <port>   Port to run the server (default: 20128)
  -H, --host <host>   Host to bind (default: 0.0.0.0)
  -n, --no-browser    Don't open browser automatically
  -l, --log           Show server logs (default: hidden)
  -t, --tray          Run in system tray mode (background)
  --skip-update       Skip auto-update check
  -h, --help          Show this help message
  -v, --version       Show version

[nix-shell:~/.cache/nixpkgs-review/pr-516830-1]$ ./results/_9router-x86_64-linux/bin/9router --version
0.4.18

[nix-shell:~/.cache/nixpkgs-review/pr-516830-1]$ ./results/_9router-x86_64-linux/bin/9router
```
Note it reports the latest version is v0.5.69.
