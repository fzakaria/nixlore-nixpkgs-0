From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: Add extra substitution for `bashcompletiondir` in M4 script
Date: Mon, 04 May 2026 20:45:19 +0000
Message-ID: <516228.c4374352883@nixpkgs.nixlore.dev>
In-Reply-To: <516228@nixpkgs.nixlore.dev>
References: <516228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516228#issuecomment-4374352883
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or here's another view, hydra builds zfs all the time.

https://cache.nixos.org/log/g8vfqqp8l05y5rpdmbcjj3cg6ka2hs3j-zfs-user-2.4.1.drv
https://cache.nixos.org/log/q6xmrw1zhxz6ffl5dk98sh4afds61abh-zfs-user-2.3.6.drv

```
checking default bash completion directory... /nix/store/h6jrnybgx3abiwv47nr8fkhbqm8d8i88-zfs-user-2.4.1/share/bash-completion/completions
```
and
```
 /nix/store/jjxngswsb214vb58qx485jhmilf0kxxy-coreutils-9.10/bin/mkdir -p '/nix/store/h6jrnybgx3abiwv47nr8fkhbqm8d8i88-zfs-user-2.4.1/share/bash-completion/completions'
 /nix/store/jjxngswsb214vb58qx485jhmilf0kxxy-coreutils-9.10/bin/install -c -m 644 contrib/bash_completion.d/zfs contrib/bash_completion.d/zpool '/nix/store/h6jrnybgx3abiwv47nr8fkhbqm8d8i88-zfs-user-2.4.1/share/bash-completion/completions'
```
