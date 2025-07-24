From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/eval: compare eval consistency and performance between Lix / Nix versions
Date: Thu, 24 Jul 2025 17:45:49 +0000
Message-ID: <427724.c3114321624@nixpkgs.nixlore.dev>
In-Reply-To: <427724@nixpkgs.nixlore.dev>
References: <427724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427724#issuecomment-3114321624
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> re: memory usage?

I'm a bit confused. I might be wrong, but it doesn't seem that these versions are actually used? At least judging from the logs for `lixPackageSets.lix_2_93.lix` (https://github.com/NixOS/nixpkgs/actions/runs/16469453994/job/46554806261?pr=427724):

```
copying path '/nix/store/4gdwf5kxk9rlbdlk6b2nlh1frsniz5wf-nix-flake-c-2.29.1-dev' from 'https://cache.nixos.org/'...
copying path '/nix/store/q6l3w2xp5ayxab4imghhwb6xkx7yllkq-nix-2.29.1-dev' from 'https://cache.nixos.org/'...
building '/nix/store/v2yizp2h25a7dbh5nf19ynb6f2s721c2-attrpaths-superset.json.drv'...
```

I'm pretty sure this is just measuring noise of nix_2_29 and the `--argstr nix` is ignored? Am I missing something?
