From: "SemMulder" <SemMulder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: actual-server 25.12.0: service fails to start
Date: Thu, 01 Jan 2026 14:45:08 +0000
Message-ID: <475898.c3703788028@nixpkgs.nixlore.dev>
In-Reply-To: <475898@nixpkgs.nixlore.dev>
References: <475898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475898#issuecomment-3703788028
X-GitHub-Login: SemMulder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like `better-sqlite3` is compiled against the wrong version of NodeJS (24.12.0 vs 22). From `nix log`:

```
➤ YN0000: │ better-sqlite3@npm:12.4.1 STDERR gyp info using node@24.12.0 | linux | x64
```
