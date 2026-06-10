From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchPnpmDeps: pnpm 11 build spams logs on darwin and gets SIGKILL on GHA runners
Date: Wed, 10 Jun 2026 02:09:29 +0000
Message-ID: <525627.c4665812645@nixpkgs.nixlore.dev>
In-Reply-To: <525627@nixpkgs.nixlore.dev>
References: <525627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525627#issuecomment-4665812645
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also experiencing this with wrangler, and also getting:
```console
2026-06-09T14:52:49.5324740Z wrangler> AggregateError: EBADF: bad file descriptor, read
2026-06-09T14:52:49.5345900Z wrangler>     at FSReqCallback.readFileAfterClose [as oncomplete] (node:internal/fs/read/context:52:21)
```
