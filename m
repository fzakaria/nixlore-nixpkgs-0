From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-build-vms: set pname and version
Date: Fri, 31 Jul 2026 08:54:29 +0000
Message-ID: <541955.c5141120405@nixpkgs.nixlore.dev>
In-Reply-To: <541955@nixpkgs.nixlore.dev>
References: <541955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541955#issuecomment-5141120405
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This one also looks bad
```
$ nix build -f. nixos-build-vms
$ ls -l result/bin
total 4
-r-xr-xr-x 2 root root 1117 Jan  1  1970 nixos-build-vms-26.11*
```
