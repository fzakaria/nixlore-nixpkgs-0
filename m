From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systems: rename extant wasi targets to wasip1
Date: Wed, 01 Jul 2026 16:54:12 +0000
Message-ID: <537429.rc3507724534@nixpkgs.nixlore.dev>
In-Reply-To: <537429.patch.629b4ee09394@nixpkgs.nixlore.dev>
References: <537429@nixpkgs.nixlore.dev> <537429.patch.629b4ee09394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537429#discussion_r3507724534
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -245,7 +245,7 @@ let
>                netbsd = "NetBSD";
>                freebsd = "FreeBSD";
>                openbsd = "OpenBSD";
> -              wasi = "Wasi";
> +              wasip1 = "WasiP1";

Is there any actual `uname -s` that supports WASI and will output this? It seems like the `null` default may be more honest.
