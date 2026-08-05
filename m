From: "jakumule" <jakumule@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qbz: 1.2.15 -> 2.0.2
Date: Wed, 05 Aug 2026 20:07:37 +0000
Message-ID: <542241.rc3723665939@nixpkgs.nixlore.dev>
In-Reply-To: <542241.patch.b57d7d26de48@nixpkgs.nixlore.dev>
References: <542241@nixpkgs.nixlore.dev> <542241.patch.b57d7d26de48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542241#discussion_r3723665939
X-GitHub-Login: jakumule
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qb/qbz/package.nix b/pkgs/by-name/qb/qbz/package.nix
> @@ -1,99 +1,111 @@
> [...]
> -    inherit (finalAttrs) src;
> -    hash = "sha256-RIR3erHN27fU9tTNQdUK0/5QDS9Dgd+O03PfqlYfRcM=";
> -  };
> +  # Build only the app binary, not every workspace member.
> +  cargoBuildFlags = [
> +    "-p"
> +    "qbz"
> +  ];

Why only compile qbz and not all the binaries ? (qbz and qbzd)

```suggestion
```
