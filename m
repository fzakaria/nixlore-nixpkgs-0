From: "rcambrj" <rcambrj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmstudio: Fix signing on Darwin
Date: Fri, 17 Apr 2026 07:33:15 +0000
Message-ID: <507139.c4266211399@nixpkgs.nixlore.dev>
In-Reply-To: <507139@nixpkgs.nixlore.dev>
References: <507139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507139#issuecomment-4266211399
X-GitHub-Login: rcambrj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this seems to work on my machine (MacOS Tahoe)
```
/usr/bin/env codesign --help
Usage: codesign -s identity [-fv*] [-o flags] [-r reqs] [-i ident] path ... # sign
       codesign -v [-v*] [-R=<req string>|-R <req file path>] path|[+]pid ... # verify
       codesign -d [options] path ... # display contents
       codesign -h pid ... # display hosting paths
       codesign --validate-constraint path ... # check the supplied constraint plist
```
is there a better way?
