From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mender-artifact: init at 4.2.0
Date: Sun, 15 Feb 2026 19:09:57 +0000
Message-ID: <482741.rc2809841455@nixpkgs.nixlore.dev>
In-Reply-To: <482741.rc2807331860@nixpkgs.nixlore.dev>
References: <482741@nixpkgs.nixlore.dev> <482741.rc2807331860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482741#discussion_r2809841455
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mender-artifact/package.nix b/pkgs/by-name/me/mender-artifact/package.nix

> Is there a bug in nix or `fetchFromGithub`? Every commit I have pushed has built. When I build with the current hash, `sha256-9VzVBMIurFDCRQBKLGOoRzOjnxNohllcBmmdCYszDxo=`, build gets pulled from cache, if I build with `sha256-J1aOX3CSxkTnGnMGOa7bdhM/pPh5JIRxWkgr8bGRQFY=`, the build also succeeeds. Don't know if there is a eval bug with finalAttrs? I think the steps to reproduce is build using version 4.2.0 with hash `sha256-9VzVBMIurFDCRQBKLGOoRzOjnxNohllcBmmdCYszDxo=`, Then upgrade version to 4.3.0 without updating hash.

Strange I don't get this when I try to reproduce the thing. Maybe I did it wrong.
