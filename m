From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarnConfigHook: rewrite git URLs in package.json
Date: Tue, 10 Feb 2026 21:15:31 +0000
Message-ID: <489040.c3880755726@nixpkgs.nixlore.dev>
In-Reply-To: <489040@nixpkgs.nixlore.dev>
References: <489040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489040#issuecomment-3880755726
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Command above was:

```
grep -rl 'yarnConfigHook' pkgs/by-name/ --include='*.nix' | sed 's|pkgs/by-name/\(..\)/\([^/]*\)/.*|\2|' | sort -u | sed 's/^/-p /' | xargs nixpkgs-review pr 489040 --post-result
```

I.e. all packages with `yarnConfigHook`. The two failures are unrelated.
