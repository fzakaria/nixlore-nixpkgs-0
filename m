From: "alex-nt" <alex-nt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jetbrains.jdk: 21.0.9-1163.86 -> 25.0.2-b329.72
Date: Mon, 09 Feb 2026 07:19:49 +0000
Message-ID: <485812.c3869794546@nixpkgs.nixlore.dev>
In-Reply-To: <485812@nixpkgs.nixlore.dev>
References: <485812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485812#issuecomment-3869794546
X-GitHub-Login: alex-nt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to build this on `aarch64-darwin` but  the package is marked as `broken`.

```
error: Package ‘jetbrains-jdk-25.0.1-b268.52’ in /nix/store/b2pmn6q817xm0k6gp0df4hz6d71lfa31-source/pkgs/development/compilers/jetbrains-jdk/default.nix:207 is marked as broken, refusing to evaluate.
```

Any idea why the new versions are broken on `darwin`? It was working prior to the unified package migration.
