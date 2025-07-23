From: "JacoMalan1" <JacoMalan1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-25.05] p2pool: 4.4 -> 4.9
Date: Wed, 23 Jul 2025 13:38:12 +0000
Message-ID: <427339.c3108538885@nixpkgs.nixlore.dev>
In-Reply-To: <427339@nixpkgs.nixlore.dev>
References: <427339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427339#issuecomment-3108538885
X-GitHub-Login: JacoMalan1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/nixpkgs-vet Got a failed lint, but it succeeds locally.

```
this path will be fetched (0.00 MiB download, 0.01 MiB unpacked):
  /nix/store/azicwy9513jj9xvc79d7r5jpjd7ypm3w-jq-1.7.1-dev
copying path '/nix/store/azicwy9513jj9xvc79d7r5jpjd7ypm3w-jq-1.7.1-dev' from 'https://cache.nixos.org'...
Using HEAD commit 5969b650d48695005f3c85e6cb8e66b3c2687e4a
Creating Git worktree for the HEAD commit in /tmp/nix-shell-131264-0/tmp.TFRmxmJ5kc/merged.. Done
Fetching base branch release-25.05 to compare against.. 5f8daa2537c4ea2764f8f6c3ae944ff68a871f25
Creating Git worktree for the base branch in /tmp/nix-shell-131264-0/tmp.TFRmxmJ5kc/base.. Done
Merging base branch into the HEAD commit in /tmp/nix-shell-131264-0/tmp.TFRmxmJ5kc/merged.. Auto-merging maintainers/maintainer-list.nix
a5daf002c86eee6469b3c7a064db85cb2845ae92
Running nixpkgs-vet..
this derivation will be built:
  /nix/store/9fiicncjby59br9hp6sp6cva58m0pw86-nixpkgs-vet.drv
this path will be fetched (1.01 MiB download, 4.02 MiB unpacked):
  /nix/store/bbfy4pbmv8hympffjbr103shp4xlpx6b-nixpkgs-vet-0.1.4
copying path '/nix/store/bbfy4pbmv8hympffjbr103shp4xlpx6b-nixpkgs-vet-0.1.4' from 'https://cache.nixos.org'...
building '/nix/store/9fiicncjby59br9hp6sp6cva58m0pw86-nixpkgs-vet.drv'...
Validated successfully
/nix/store/flqlmdjasy4rhc8y7wx3abdc5a6ihy6d-nixpkgs-vet
Cleaning up.. Done
```
