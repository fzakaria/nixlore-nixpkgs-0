From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ibus: 1.5.34 -> 1.5.35
Date: Tue, 08 Dec 2026 21:47:11 +0000
Message-ID: <589998.rc4848209158@nixpkgs.nixlore.dev>
In-Reply-To: <589998.patch.b2b145c482a9@nixpkgs.nixlore.dev>
References: <589998@nixpkgs.nixlore.dev> <589998.patch.b2b145c482a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589998#discussion_r4848209158
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ib/ibus/package.nix b/pkgs/by-name/ib/ibus/package.nix
> @@ -1,12 +1,13 @@
> [...]
> -  replaceVars,
>    fetchFromGitHub,
>    fetchpatch,
> -  autoreconfHook,
> +  meson,
> +  mesonEmulatorHook,
> +  ninja,
> +  bash,

```suggestion
  bashNonInteractive,
```

also the usages below
