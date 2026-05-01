From: "emaiax" <emaiax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iterm2: fix download URL extraction in update.sh
Date: Fri, 01 May 2026 23:57:04 +0000
Message-ID: <513184.c4362205144@nixpkgs.nixlore.dev>
In-Reply-To: <513184@nixpkgs.nixlore.dev>
References: <513184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513184#issuecomment-4362205144
X-GitHub-Login: emaiax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## error

```
Going to be running update for following packages:
 - iterm2-3.6.6

Press Enter key to continue...

Running update for:
Enqueuing group of 1 packages
 - iterm2-3.6.6: UPDATING ...
 - iterm2-3.6.6: ERROR

--- SHOWING ERROR LOG FOR iterm2-3.6.6 ----------------------

(...)

/root/github/nixpkgs/pkgs/by-name/it/iterm2/update.sh: line 11: syntax error near unexpected token `)'

--- SHOWING ERROR LOG FOR iterm2-3.6.6 ----------------------
The update script for iterm2-3.6.6 failed with exit code 2
```

## darwin

```
$ nix-shell maintainers/scripts/update.nix --argstr package iterm2

Going to be running update for following packages:
 - iterm2-3.6.6

Press Enter key to continue...

Running update for:
Enqueuing group of 1 packages
 - iterm2-3.6.6: UPDATING ...
 - iterm2-3.6.6: DONE.

Packages updated!
```

## linux

```
$ nix-shell maintainers/scripts/update.nix --argstr package iterm2

Going to be running update for following packages:
 - iterm2-3.6.6

Press Enter key to continue...

Running update for:
Enqueuing group of 1 packages
 - iterm2-3.6.6: UPDATING ...
 - iterm2-3.6.6: DONE.

Packages updated!
```
