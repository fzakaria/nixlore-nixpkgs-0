From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildLuarocksPackage: fix cross compilation wrapping
Date: Mon, 09 Mar 2026 16:40:42 +0000
Message-ID: <481511.c4025118577@nixpkgs.nixlore.dev>
In-Reply-To: <481511@nixpkgs.nixlore.dev>
References: <481511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481511#issuecomment-4025118577
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested that these build properly:

```
nix build -Lf. pkgsCross.armv7l-hf-multiplatform.lua54Packages.cjson lua54Packages.tree-sitter-http
```

Let me know please if you can think of other edge cases that will challenge the changes made here.
