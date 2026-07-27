From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rust/import-cargo-lock: performance cleanups
Date: Mon, 27 Jul 2026 18:55:49 +0000
Message-ID: <542030.rc3660057657@nixpkgs.nixlore.dev>
In-Reply-To: <542030.patch.1de59380f947@nixpkgs.nixlore.dev>
References: <542030@nixpkgs.nixlore.dev> <542030.patch.1de59380f947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542030#discussion_r3660057657
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/import-cargo-lock.nix b/pkgs/build-support/rust/import-cargo-lock.nix
> @@ -8,7 +8,72 @@
> [...]
> +    deepSeq
> +    elemAt
> +    filter
> +    hasAttr
> +    listToAttrs
> +    match
> +    readFile
> +    ;

I'd pull all these from `lib` unless there they weren't exported.
