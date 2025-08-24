From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixos-containers: actually eliminate costs if no containers are used
Date: Sun, 24 Aug 2025 20:14:00 +0000
Message-ID: <427001.rc2296792389@nixpkgs.nixlore.dev>
In-Reply-To: <427001.rc2296779104@nixpkgs.nixlore.dev>
References: <427001@nixpkgs.nixlore.dev> <427001.rc2296779104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427001#discussion_r2296792389
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -85,6 +85,9 @@
>    and called `setup.py` from the source tree, which is deprecated.
>    The modern alternative is to configure `pyproject = true` with `build-system = [ setuptools ]`.
>  
> +- `boot.enableContainers` is only turned on when a NixOS container is defined in `boot.containers`.

seems like we can't link to those options as they not part of the release notes
