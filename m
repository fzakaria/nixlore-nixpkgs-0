From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.capnp-rpc{,-net,-unix}: init at 2.1.2
Date: Sun, 27 Sep 2026 12:36:05 +0000
Message-ID: <565838.rc4115353375@nixpkgs.nixlore.dev>
In-Reply-To: <565838.patch.0d996e3d247a@nixpkgs.nixlore.dev>
References: <565838@nixpkgs.nixlore.dev> <565838.patch.0d996e3d247a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565838#discussion_r4115353375
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/capnp-rpc/unix.nix b/pkgs/development/ocaml-modules/capnp-rpc/unix.nix
> @@ -0,0 +1,64 @@
> [...]
> +  preCheck = ''
> +    export XDG_CACHE_HOME="$TMPDIR/cache"
> +  '';
> +
> +  meta = capnp-rpc.meta // {
> +    description = "Unix helpers for Cap'n Proto RPC services";
> +  };
> +})

```suggestion
}
```
