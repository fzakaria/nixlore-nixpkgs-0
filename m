From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exactaudiocopy: set pname and version instead of name
Date: Sat, 24 Jan 2026 13:00:29 +0000
Message-ID: <483007.c3794591669@nixpkgs.nixlore.dev>
In-Reply-To: <483007@nixpkgs.nixlore.dev>
References: <483007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483007#issuecomment-3794591669
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That version of `cygwin` (3.6.1-1) has been removed from the [mirror](https://mirrors.kernel.org/sourceware/cygwin/x86_64/release/cygwin/)

Available versions currently are:

- 3.6.2-1
- 3.6.3-1
- 3.6.5-1
- 3.6.6-1
- 3.7.0-0-xxx

I tried this and got it to build and run successfully.

```nix
  cygwin = fetchurl {
    url = "https://mirrors.kernel.org/sourceware/cygwin/x86_64/release/cygwin/cygwin-3.6.6-1-x86_64.tar.xz";
    hash = "sha256-xcgYjfVB9dF0twGC1ww7r4NCPHT/+aEk1CMmS7ndJuA=";
  };
```
