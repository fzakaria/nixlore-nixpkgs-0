From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Libxml2: libxml2: denial of service via crafted xml catalogs
Date: Mon, 19 Jan 2026 13:11:27 +0000
Message-ID: <480808.c3768270629@nixpkgs.nixlore.dev>
In-Reply-To: <480808@nixpkgs.nixlore.dev>
References: <480808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480808#issuecomment-3768270629
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got as far as sqlite on an aarch64-darwin, which ended in the following error:

```
sqlite> 14 errors out of 399422 tests on  Darwin 64-bit
sqlite> !Failures on these tests: busy2-1.1.3 busy2-1.2.3 walsetlk-2.1.3 walsetlk-2.1.6 walsetlk-2.1.8 walsetlk-2.1.10 walsetlk-2.1.12 walsetlk-2.1.14 walsetlk-2.2.3 walsetlk-2.2.6 walsetlk-2.2.8 walsetlk-2.2.10 walsetlk-2.2.12 walsetlk-2.2.14
sqlite> All memory allocations freed - no leaks
sqlite> Maximum memory usage: 94016 bytes
sqlite> Current memory usage: 0 bytes
sqlite> Number of malloc()  : -1 calls
sqlite> make: *** [/nix/var/nix/builds/nix-61964-3091257471/sqlite-src-3510200/main.mk:1852: tcltest] Error 1
```

(no idea if related. This is off 480844/head, but could have the same problem on staging)
