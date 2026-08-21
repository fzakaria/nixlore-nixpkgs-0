From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clasp-common-lisp: 2.7.0 -> 3.0.1
Date: Fri, 21 Aug 2026 04:37:26 +0000
Message-ID: <554892.rc3827295463@nixpkgs.nixlore.dev>
In-Reply-To: <554892.rc3827283780@nixpkgs.nixlore.dev>
References: <554892@nixpkgs.nixlore.dev> <554892.rc3827283780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554892#discussion_r3827295463
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/clasp/default.nix b/pkgs/development/compilers/clasp/default.nix
> @@ -1,30 +1,38 @@
> [...]
> +  llvmPackages_22,
>    fetchzip,
> +  ninja,
>    sbcl,
>    pkg-config,
> -  fmt_9,
> +  writableTmpDirAsHomeHook,
> +  boost,

no strong reason, just an artifact of how we fixed up nativeBuildInputs vs. buildInputs. we habitually tend to match the arguments to the rough order they're used in the rest of the file below, but we can minimize the diff if that's desired.
