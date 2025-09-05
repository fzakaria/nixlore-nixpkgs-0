From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: fix typos in md files
Date: Fri, 05 Sep 2025 14:51:00 +0000
Message-ID: <439306.rc2325317712@nixpkgs.nixlore.dev>
In-Reply-To: <439306.rc2322026016@nixpkgs.nixlore.dev>
References: <439306@nixpkgs.nixlore.dev> <439306.rc2322026016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439306#discussion_r2325317712
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/special/fhs-environments.section.md b/doc/build-helpers/special/fhs-environments.section.md
> @@ -1,6 +1,6 @@
>  # buildFHSEnv {#sec-fhs-environments}
>  
> -`buildFHSEnv` provides a way to build and run FHS-compatible lightweight sandboxes. It creates an isolated root filesystem with the host's `/nix/store`, so its footprint in terms of disk space is quite small. This allows you to run software which is hard or unfeasible to patch for NixOS; 3rd-party source trees with FHS assumptions, games distributed as tarballs, software with integrity checking and/or external self-updated binaries for instance.
> +`buildFHSEnv` provides a way to build and run FHS-compatible lightweight sandbox. It creates an isolated root filesystem with the host's `/nix/store`, so its footprint in terms of disk space is quite small. This allows you to run software which is hard or unfeasible to patch for NixOS; 3rd-party source trees with FHS assumptions, games distributed as tarballs, software with integrity checking and/or external self-updated binaries for instance.

i believe `an` would be correct here, instead of `a`. The rules on which to use are imprecise at best, but `an` sounds better when saying it out loud, so that's the one I would go with.
