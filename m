From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uutils-{tar,login,hostname}: init
Date: Sat, 17 Jan 2026 10:19:14 +0000
Message-ID: <478872.c3762997631@nixpkgs.nixlore.dev>
In-Reply-To: <478872@nixpkgs.nixlore.dev>
References: <478872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478872#issuecomment-3762997631
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> hostname and login contain multiple executable files.

That should probably be the case, but currently, it is not:

```
[nix-shell:~/.cache/nixpkgs-review/pr-478872]$ ls -l results/uutils-hostname-x86_64-linux/bin/
total 642
-r-xr-xr-x 2 root root 1413952 Jan  1  1970 hostname

[nix-shell:~/.cache/nixpkgs-review/pr-478872]$ ls -l results/uutils-tar-x86_64-linux/bin/
total 466
-r-xr-xr-x 2 root root 1014808 Jan  1  1970 tarapp

[nix-shell:~/.cache/nixpkgs-review/pr-478872]$ ls -l results/uutils-login-x86_64-linux/bin/
total 614
-r-xr-xr-x 2 root root 1352416 Jan  1  1970 shadow
```
