From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: expand-response-params (on riscv64-linux)
Date: Tue, 26 May 2026 12:19:23 +0000
Message-ID: <519932.c4544007056@nixpkgs.nixlore.dev>
In-Reply-To: <519932@nixpkgs.nixlore.dev>
References: <519932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/519932#issuecomment-4544007056
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A binary cache shouldn't fix this, it's a build error. If the binary cache has a built derivation, it's doing something wrong. Or I'm misunderstanding something, in which case a link to the relevant documentation would be much appreciated.

Hi,

My bad you have right , have misse that :

```
bootstrap-stage1-stdenv-linux/setup: line 1769: 30 Segmentation fault
"$CC" -std=c99 -O3 -o "expand-response-params" expand-response-params.c
```

But my response was more related to a rise issue that I was able to identify and correct as indicated.

But indeed, it's not related to your problem; sorry, I replied too quickly.

PS : However, I can test it on riscv64 when I have some time.

Best Regards
