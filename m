From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unrar-free: fix darwin build
Date: Wed, 28 Jan 2026 19:48:01 +0000
Message-ID: <484831.c3813525492@nixpkgs.nixlore.dev>
In-Reply-To: <484831@nixpkgs.nixlore.dev>
References: <484831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484831#issuecomment-3813525492
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test OK on darwin-aarch64 platform:

```shell
darwin01 ~/nixpkgs (git)-[master] % ./result/bin/unrar-free test.rar

unrar-free 0.3.3  Copyright (C) 2004  Ben Asselstine, Jeroen Dekkers


Extracting from /Users/anthonyroussel/nixpkgs/test.rar

Extracting  testfile.txt                                              OK        
All OK
```
