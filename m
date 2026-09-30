From: "kaayzouee" <kaayzouee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: 12.1.2 -> 12.1.4
Date: Wed, 30 Sep 2026 12:32:09 +0000
Message-ID: <563623.c5911361978@nixpkgs.nixlore.dev>
In-Reply-To: <563623@nixpkgs.nixlore.dev>
References: <563623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563623#issuecomment-5911361978
X-GitHub-Login: kaayzouee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Finally done!!**
I will push all of them tomorrow because I need to document changes
Output of `nix-store --realise "$GHIDRA_DRV" --check -K`:
```bash
making symlink relative: /nix/store/3qxkxp5cwjkl2hzbnv1v1z6j0fl3a7w0-ghidra-12.1.4/bin/ghidra-convertStorage
making symlink relative: /nix/store/3qxkxp5cwjkl2hzbnv1v1z6j0fl3a7w0-ghidra-12.1.4/bin/ghidra-bsim_ctl
making symlink relative: /nix/store/3qxkxp5cwjkl2hzbnv1v1z6j0fl3a7w0-ghidra-12.1.4/bin/ghidra
making symlink relative: /nix/store/3qxkxp5cwjkl2hzbnv1v1z6j0fl3a7w0-ghidra-12.1.4/bin/ghidra-launch.sh
making symlink relative: /nix/store/3qxkxp5cwjkl2hzbnv1v1z6j0fl3a7w0-ghidra-12.1.4/bin/ghidra-ghidraClean
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/3qxkxp5cwjkl2hzbnv1v1z6j0fl3a7w0-ghidra-12.1.4
```
git status:
```bash
usr ~/update-ghidra-version (ghidra-12.1.4-review)> git status
On branch ghidra-12.1.4-review
Your branch and 'origin/ghidra-12.1.4-review' have diverged,
and have 1 and 1 different commits each, respectively.
  (use "git pull" if you want to integrate the remote branch with yours)

Changes to be committed:
  (use "git restore --staged <file>..." to unstage)
	new file:   pkgs/tools/security/ghidra/0005-Reproducible-archive-timestamps.patch
	new file:   pkgs/tools/security/ghidra/0006-Reproducible-PyGhidra-sdist.patch
	new file:   pkgs/tools/security/ghidra/antlr-reproducible.nix
	modified:   pkgs/tools/security/ghidra/build.nix
	modified:   pkgs/tools/security/ghidra/deps.json
```
