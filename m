From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ibus: 1.5.34 -> 1.5.35
Date: Tue, 08 Dec 2026 21:53:27 +0000
Message-ID: <589998.rc4848281774@nixpkgs.nixlore.dev>
In-Reply-To: <589998.patch.b2b145c482a9@nixpkgs.nixlore.dev>
References: <589998@nixpkgs.nixlore.dev> <589998.patch.b2b145c482a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589998#discussion_r4848281774
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ib/ibus/package.nix b/pkgs/by-name/ib/ibus/package.nix
> @@ -46,59 +44,38 @@
> [...]
> -    # Upstream PR: https://github.com/ibus/ibus/pull/2929
> +    # Fix configuration summaries when optional bindings are unavailable.
> +    # https://github.com/ibus/ibus/pull/2989
>      (fetchpatch {
> -      name = "fix-gtk-crashes.patch";
> -      url = "https://github.com/ibus/ibus/commit/c534999a9dbea2666864250d74e058ecfb46e76f.patch";
> -      hash = "sha256-1h48hvdrDh2Qh4+SufL147CxlfiwvP/Jv509X0WnbrA=";
> +      name = "ibus-initialize-optional-dependency-variables.patch";

should this patched be vendored as well?

https://github.com/ibus/ibus/pull/2989
