From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencode: 1.1.41 -> 1.1.47
Date: Fri, 30 Jan 2026 20:20:43 +0000
Message-ID: <485439.c3825570028@nixpkgs.nixlore.dev>
In-Reply-To: <485439@nixpkgs.nixlore.dev>
References: <485439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485439#issuecomment-3825570028
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is a hash mismatch on linux:

```
error: hash mismatch in fixed-output derivation '/nix/store/s080a77f89zpc3hwq0kvy34as0d6yxxh-opencode-node_modules-1.1.45.drv':
         specified: sha256-BJmyALnZEiAnC8+bsri5Me1Z0Vtf6A/27e7Eve4IvDo=
            got:    sha256-zkinMkPR1hCBbB5BIuqozQZDpjX4eiFXjM6lpwUx1fM=
```
