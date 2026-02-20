From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_xanmod, linux_xanmod_latest: 2026-02-19
Date: Fri, 20 Feb 2026 16:16:00 +0000
Message-ID: <492378.c3935824236@nixpkgs.nixlore.dev>
In-Reply-To: <492378@nixpkgs.nixlore.dev>
References: <492378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492378#issuecomment-3935824236
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do any distro kernels set it to m?

From what I can see, no. Xanmod-wise, there is only [us and the AUR](https://repology.org/projects/?search=xanmod), and no variant there does that.

As for the normal kernel, [Fedora](https://src.fedoraproject.org/rpms/kernel/blob/rawhide/f/kernel-x86_64-fedora.config#_8249) and [Arch](https://gitlab.archlinux.org/archlinux/packaging/packages/linux/-/blob/main/config.x86_64?ref_type=heads#L1433) have it set to `y`, and for most distros it will probably be the same since it's the default.
