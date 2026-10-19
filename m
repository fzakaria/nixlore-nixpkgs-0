From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixVersions.nix_2_31: drop
Date: Mon, 19 Oct 2026 21:30:05 +0000
Message-ID: <576127.rc4319069781@nixpkgs.nixlore.dev>
In-Reply-To: <576127.patch.aa40cdfc9144@nixpkgs.nixlore.dev>
References: <576127@nixpkgs.nixlore.dev> <576127.patch.aa40cdfc9144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576127#discussion_r4319069781
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-heuristic-gc/0001-nix-2.35.patch b/pkgs/by-name/ni/nix-heuristic-gc/0001-nix-2.35.patch
> @@ -0,0 +1,36 @@
> [...]
> ++#endif
> +                 }
> +
> +                 nix::GCResults results;
> +
> +-                // TODO figure out why clang/darwin won't allow casting
> +-                // to a nix::GcStore and remove this nasty hack
> ++                // Work around vtable pinning issue in fixed in nix 2.35 in:

God so many typos. I'll clean this up for the upstream PR, but it's otherwise only cosmetic here.
