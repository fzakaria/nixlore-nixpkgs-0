From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] which: split info & man outputs
Date: Mon, 09 Feb 2026 14:46:41 +0000
Message-ID: <488729.c3872168938@nixpkgs.nixlore.dev>
In-Reply-To: <488729@nixpkgs.nixlore.dev>
References: <488729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488729#issuecomment-3872168938
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to run:

```
nix build -Lf. which
```

And it failed to build top-level `which`, due to errors in dependencies. It did build however at least 1 derivation of `which` with a different `stdenv`.
