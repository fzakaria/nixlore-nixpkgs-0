From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: document pkgs.callPackage and friends
Date: Sat, 10 Oct 2026 13:57:08 +0000
Message-ID: <506597.rc4237847825@nixpkgs.nixlore.dev>
In-Reply-To: <506597.patch.6e2fc8cecd73@nixpkgs.nixlore.dev>
References: <506597@nixpkgs.nixlore.dev> <506597.patch.6e2fc8cecd73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506597#discussion_r4237847825
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/splice.nix b/pkgs/top-level/splice.nix
> @@ -116,10 +116,99 @@ in
> [...]
> +
> +    `extraAutoArgs`
> +
> +    : Attribute set on top of a spliced package set to automatically apply to `fn`'s arguments.
> +
> +    `fn`
> +
> +    : Function (or path to import) that takes in an attribute set composed of `extraAutoArgs`, a spliced package set, `args` and overridden arguments.

no paranthesis
