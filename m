From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: refactor tempdir context manager in test_tmpdir.py
Date: Fri, 10 Jul 2026 15:38:35 +0000
Message-ID: <540017.c4936972404@nixpkgs.nixlore.dev>
In-Reply-To: <540017@nixpkgs.nixlore.dev>
References: <540017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540017#issuecomment-4936972404
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
E               PermissionError: [Errno 13] Permission denied: '/tmp/not-too-long/nixos-rebuild.trmrtzz5'
```

Huh, interesting, this definitely seems to be a sandbox issue. For some reason it seems that the sandbox in macOS doesn't allow writing in `/tmp`?
