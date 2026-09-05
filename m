From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sable-unwrapped: 1.19.4 -> 1.20.0
Date: Sat, 05 Sep 2026 11:03:24 +0000
Message-ID: <543051.c5551333256@nixpkgs.nixlore.dev>
In-Reply-To: <543051@nixpkgs.nixlore.dev>
References: <543051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543051#issuecomment-5551333256
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

I tried to install Sable by adding `pkgs.sable` to my config, but i don't have `sable` in my `$PATH`

I tried to execute directly from `nixpkgs` with this command :

```sh
nix run github:NixOS/nixpkgs#legacyPackages.x86_64-linux.sable
```

I get this error :

```txt
error: unable to execute '/nix/store/xri8j5b65irmw00cn1yicfian5prnzc3-sable-unwrapped-1.20.0/bin/sable-unwrapped': No such file or directory
```

And this command :

```sh
ls -l /nix/store/xri8j5b65irmw00cn1yicfian5prnzc3-sable-unwrapped-1.20.0
```

Gives this outputs :

```txt
total 1540
dr-xr-xr-x 1 root root    9498 1970-01-01 01:00 assets
-r--r--r-- 1 root root    1481 1970-01-01 01:00 config.json
-r--r--r-- 1 root root    4631 1970-01-01 01:00 index.html
-r--r--r-- 1 root root     974 1970-01-01 01:00 index.html.br
-r--r--r-- 1 root root    4308 1970-01-01 01:00 manifest.json
-r--r--r-- 1 root root 1255067 1970-01-01 01:00 pdf.worker.min.js
dr-xr-xr-x 1 root root      78 1970-01-01 01:00 public
-r--r--r-- 1 root root   40970 1970-01-01 01:00 sw.js
-r--r--r-- 1 root root  238988 1970-01-01 01:00 sw.js.map
-r--r--r-- 1 root root    1103 1970-01-01 01:00 wrangler.json
-r--r--r-- 1 root root     445 1970-01-01 01:00 wrangler.json.br
```

The `bin` directory seems to not exists

How to use Sable ?
