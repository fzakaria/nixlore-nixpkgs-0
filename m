From: "alexanderkjeldaas" <alexanderkjeldaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 0.15.29 -> 1.0.10
Date: Mon, 03 Nov 2025 19:44:54 +0000
Message-ID: <457565.c3482222286@nixpkgs.nixlore.dev>
In-Reply-To: <457565@nixpkgs.nixlore.dev>
References: <457565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457565#issuecomment-3482222286
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting this on nixos under wsl 2
```
$ bun --version
1.3.1
$ opencode | head
Bun is a fast JavaScript runtime, package manager, bundler, and test runner. (1.3.0+b0a6feca5)

Usage: bun <command> [...flags] [...args]

Commands:
  run       ./my-script.ts       Execute a file with Bun
            lint                 Run a package.json script
  test                           Run unit tests with Bun
  x         nuxi                 Execute a package binary (CLI), installing if needed (bunx)
  repl                           Start a REPL session with Bun
  ```
is there a workaround?
