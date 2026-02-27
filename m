From: "vale981" <vale981@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roswell: 24.10.115 -> 26.02.116
Date: Fri, 27 Feb 2026 15:06:11 +0000
Message-ID: <493527.c3973433854@nixpkgs.nixlore.dev>
In-Reply-To: <493527@nixpkgs.nixlore.dev>
References: <493527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493527#issuecomment-3973433854
X-GitHub-Login: vale981
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```

newfstatat(AT_FDCWD, "/nix/store/zb908myckky3j3306gk6zxlwnnf51cii-roswell-26.02.116/bin/lisp/", 0x7ffdad2bc360, 0) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/zb908myckky3j3306gk6zxlwnnf51cii-roswell-26.02.116/etc/roswell/", {st_mode=S_IFDIR|0555, st_size=4096, ...}, 0) = 0
```
from a quick strace
