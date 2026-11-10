From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart_1_0: fix build, drop unused dependencies
Date: Tue, 10 Nov 2026 00:05:43 +0000
Message-ID: <584516.c6754909828@nixpkgs.nixlore.dev>
In-Reply-To: <584516@nixpkgs.nixlore.dev>
References: <584516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584516#issuecomment-6754909828
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> looks good besides one comment
> 
> can't test with live instance right now since it's still on `0.15`

GPT 6.1 Sol tested this for me:
```
Passed on x86_64-linux, PR head fd89e9b.

- Unmodified Nix build succeeded.
- Verified 72 messages and attachment hashes across five RocksDB restarts, including SIGKILL recovery.
- No segfaults or invalid frees observed.
```
