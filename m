From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmux: 3.5a -> 3.6
Date: Thu, 27 Nov 2025 06:33:10 +0000
Message-ID: <465187.c3584394287@nixpkgs.nixlore.dev>
In-Reply-To: <465187@nixpkgs.nixlore.dev>
References: <465187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465187#issuecomment-3584394287
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When the system is updated from `3.5` with running `tmux` with `nixos-rebuild switch` then  `tmux` / `tmux a` don't work:

```
$ tmux a
open terminal failed: not a terminal
$ tmux
open terminal failed: not a terminal
```

Rolling back just `tmux` to `3.5` gives access to existing sessions back.
