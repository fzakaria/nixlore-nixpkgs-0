From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wanderer: init at 0.21.0, nixos/wanderer: init
Date: Thu, 15 Oct 2026 08:21:06 +0000
Message-ID: <445238.rc4280673749@nixpkgs.nixlore.dev>
In-Reply-To: <445238.patch.fba87d975320@nixpkgs.nixlore.dev>
References: <445238@nixpkgs.nixlore.dev> <445238.patch.fba87d975320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445238#discussion_r4280673749
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wanderer/package.nix b/pkgs/by-name/wa/wanderer/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +    inherit version;
> +    pname = "wanderer-web";
> +
> +    src = "${src}/web";
> +    npmDepsHash = "sha256-nJD5cf+PG8etjl/z3FUtGyygiBgGuhjtFe54buDSqm8=";
> +
> +    makeCacheWritable = true;
> +    npmFlags = [ "--legacy-peer-deps" ];

```suggestion
```
