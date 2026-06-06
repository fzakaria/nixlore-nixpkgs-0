From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex: 0.136.0 -> 0.137.0
Date: Sat, 06 Jun 2026 11:25:21 +0000
Message-ID: <528330.c4638359155@nixpkgs.nixlore.dev>
In-Reply-To: <528330@nixpkgs.nixlore.dev>
References: <528330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528330#issuecomment-4638359155
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just as a tip: To update a package you can just run:

```bash
nix-shell maintainers/scripts/update.nix --argstr package codex --argstr commit true
```

which uses the `updateScript` to fetch the newest version, update the hashes, and write the commit message. No need to waste tokens on that.
