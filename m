From: "gmvar" <gmvar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rust-script: add acuteaangle to maintainers, add missing dependency, refactor
Date: Mon, 22 Dec 2025 18:03:35 +0000
Message-ID: <469442.c3683238859@nixpkgs.nixlore.dev>
In-Reply-To: <469442@nixpkgs.nixlore.dev>
References: <469442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469442#issuecomment-3683238859
X-GitHub-Login: gmvar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `gcc` needs to be added as a dependency. 

```
$ rust-script --expr '1+2'
error: linker `cc` not found
  |
  = note: No such file or directory (os error 2)

error: could not compile `expr_8d79933ce6c2dbf1c16a1c75` (bin "expr_8d79933ce6c2dbf1c16a1c75") due to 1 previous error
error: Could not execute cargo
```
