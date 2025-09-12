From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] make-{iso9660-image,squashfs,system-tarball}: drop references to build closure
Date: Fri, 12 Sep 2025 12:28:33 +0000
Message-ID: <425700.c3285098006@nixpkgs.nixlore.dev>
In-Reply-To: <425700@nixpkgs.nixlore.dev>
References: <425700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425700#issuecomment-3285098006
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would check [`exportReferencesGraph`](https://nix.dev/manual/nix/2.30/language/advanced-attributes#adv-attr-exportReferencesGraph) or [`builtins.addDrvOutputDependencies`](https://nix.dev/manual/nix/2.30/language/builtins.html#builtins-addDrvOutputDependencies) possibly combined with [`builtins.getContext`](https://nix.dev/manual/nix/2.30/language/builtins.html#builtins-getContext)
