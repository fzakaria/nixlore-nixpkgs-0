From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] singularity: 4.4.1 -> 4.4.2
Date: Sun, 01 Nov 2026 23:10:05 +0000
Message-ID: <528612.c6565293138@nixpkgs.nixlore.dev>
In-Reply-To: <528612@nixpkgs.nixlore.dev>
References: <528612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528612#issuecomment-6565293138
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> $ nix run github:NixOS/nixpkgs/refs/pull/528612/head#singularity -- exec $(nix build --no-link --print-out-paths github:NixOS/nixpkgs/refs/pull/528612/head#singularity.tests.image-hello-cowsay) hello
> INFO:    Mounting image with FUSE.
> WARNING: While checking for rootless overlay support: while looking for mount command: exec: "mount": executable file not found in $PATH
> WARNING: passwd file doesn't exist in container, not updating
> WARNING: group file doesn't exist in container, not updating
> FATAL:   While running host post start tasks: while unmounting fuse directory: /tmp/rootfs-391786260/root: fusermount not available while trying to perform unmount: exec: "fusermount": executable file not found in $PATH
> ERROR:   Failed to clean up FUSE mount: while unmounting fuse directory: /tmp/rootfs-391786260/root: fusermount not available while trying to perform unmount: exec: "fusermount": executable file not found in $PATH
> ERROR:   While running host cleanup tasks: encountered errors during CleanupHost: [while unmounting fuse directory: /tmp/rootfs-391786260/root: fusermount not available while trying to perform unmount: exec: "fusermount": executable file not found in $PATH]
> ERROR:   Unprivileged host cleanup failed: host cleanup failed
> FATAL:   host post start process failed: host post start tasks failed
> ```

Should be fixed now.
