From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] glibc: 2.42 -> 2.43
Date: Thu, 26 Mar 2026 13:29:32 +0000
Message-ID: <502924.c4134806740@nixpkgs.nixlore.dev>
In-Reply-To: <502924@nixpkgs.nixlore.dev>
References: <502924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502924#issuecomment-4134806740
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The "const" change may turn out annoying (from distro point of view), at least for packages which use `-Werror` setup inappropriate for distro side.  It's actually a really nice improvement from C programmer's point of view (except for the usual hurdle that you often can only rely on features after several years have passed).


I created a jobset already:
https://hydra.nixos.org/jobset/nixpkgs/pr-502924-glibc-2.43
but I'll delay Hydra working on this until there's free capacity.  Typically we get a couple days of *-linux idling at the end of each `staging-next*` cycle, estimated in about a week from now.
