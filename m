From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libuv: fails to build on aarch64-darwin
Date: Fri, 05 Sep 2025 10:55:40 +0000
Message-ID: <440343.c3257941575@nixpkgs.nixlore.dev>
In-Reply-To: <440343@nixpkgs.nixlore.dev>
References: <440343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440343#issuecomment-3257941575
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, @fmbearmf! 🙇 Your solution works!

```diff
-    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
+    nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";
```
