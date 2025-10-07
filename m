From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: add shebang fixup hook
Date: Tue, 07 Oct 2025 17:37:44 +0000
Message-ID: <449340.rc2411411554@nixpkgs.nixlore.dev>
In-Reply-To: <449340.patch.4a84527eb681@nixpkgs.nixlore.dev>
References: <449340@nixpkgs.nixlore.dev> <449340.patch.4a84527eb681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449340#discussion_r2411411554
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/python-shebangs-fixup-hook.sh b/pkgs/development/interpreters/python/hooks/python-shebangs-fixup-hook.sh
> @@ -0,0 +1,24 @@
> +# shellcheck shell=bash
> +
> +# Setup hook for fixing Python shebangs

Ok lastly I would just put a little more explanation as to why this is needed. My guess is it's something like "when cross-compiling patchShebangs patches with the wrong Python shebang so we need to fix it up" 

Other than that lgtm.
