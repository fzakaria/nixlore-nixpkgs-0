From: "zspher" <zspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zathura: missing link numbering
Date: Tue, 09 Jun 2026 18:57:54 +0000
Message-ID: <530031.c4663056088@nixpkgs.nixlore.dev>
In-Reply-To: <530031@nixpkgs.nixlore.dev>
References: <530031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/530031#issuecomment-4663056088
X-GitHub-Login: zspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wouldn't the problem be caused by `strictDeps` and not `__structuredAttrs`?

setting
```
            zathura_core = prevx.zathura_core.overrideAttrs (oldAttrs: {
              __structuredAttrs = true;
              strictDeps = false;
            });
```
still results in the issue
