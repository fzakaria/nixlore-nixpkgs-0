From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: make --diff works with 'dry-activate'
Date: Tue, 24 Feb 2026 23:25:12 +0000
Message-ID: <493808.c3955297678@nixpkgs.nixlore.dev>
In-Reply-To: <493808@nixpkgs.nixlore.dev>
References: <493808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493808#issuecomment-3955297678
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've tested it now, and sorry for missing the fact that `dry-build` fails with `--diff` to begin with.
> 
> Aside from the fact that we warn on no-op only for `dry-build` and not for e.g. `repl`, everything looks good. For consistency, I suggest either removing the warning, or warning on all actions for which `--diff` is a no-op.

Ok, good catch. I added all actions that `--diff` is a no-op.
