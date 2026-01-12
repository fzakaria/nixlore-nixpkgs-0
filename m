From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rgrc: init at 0.6.5
Date: Mon, 12 Jan 2026 00:32:28 +0000
Message-ID: <475839.c3736536303@nixpkgs.nixlore.dev>
In-Reply-To: <475839@nixpkgs.nixlore.dev>
References: <475839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475839#issuecomment-3736536303
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for this package!

When I use the ``--aliases`` command, it outputs the store path for rgrc, which is not what you'd want to put in your shell config.
Example:
```
rgrc --aliases
alias blkid='/nix/store/2fvzfqrzbv47fs37zd331nhf471is2bx-rgrc-0.6.5/bin/rgrc blkid'
```

I'm not sure if that should be considered a bug in the NixOS pkg, or an upstream bug.
