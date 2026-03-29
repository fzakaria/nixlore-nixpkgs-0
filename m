From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission_4-{mac,qt,qt5}: enable mac gui
Date: Sun, 29 Mar 2026 07:46:35 +0000
Message-ID: <500850.c4149644324@nixpkgs.nixlore.dev>
In-Reply-To: <500850@nixpkgs.nixlore.dev>
References: <500850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500850#issuecomment-4149644324
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so it's me that's different here. If I try to set the cache path explicitly, I get:
```
[  2%] Building C object third-party/wildmat/CMakeFiles/wildmat.dir/wildmat.c.o
clang++: warning: argument unused during compilation: '-fmodules-cache-path=_tmp_modules_cache' [-Wunused-command-line-argument]
```
So that doesn't make much sense so far.
