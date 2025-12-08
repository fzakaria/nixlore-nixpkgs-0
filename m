From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/tests: Use --option to enable abort-on-warn
Date: Mon, 08 Dec 2025 23:05:05 +0000
Message-ID: <468901.c3629394663@nixpkgs.nixlore.dev>
In-Reply-To: <468901@nixpkgs.nixlore.dev>
References: <468901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468901#issuecomment-3629394663
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the Lix implementation of builtins.warn isn't going to support the legacy environment variable.

it doesn't.
```
❯ NIX_ABORT_ON_WARN=1 nix-instantiate --eval --expr 'builtins.warn "hoi" null'                            
warning: hoi
null
```
