From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: go-away
Date: Wed, 31 Dec 2025 23:31:22 +0000
Message-ID: <475628.c3703043554@nixpkgs.nixlore.dev>
In-Reply-To: <475628@nixpkgs.nixlore.dev>
References: <475628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475628#issuecomment-3703043554
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems not running `go generate` / `make assets`  for the `goModules` will fix them?

```
  overrideModAttrs = _: {
    preBuild = null;
  };
```
