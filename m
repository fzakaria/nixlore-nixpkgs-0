From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goofcord: 1.7.1 -> 2.2.0
Date: Mon, 13 Apr 2026 13:50:01 +0000
Message-ID: <487177.rc3073428446@nixpkgs.nixlore.dev>
In-Reply-To: <487177.patch.4b067448c5c1@nixpkgs.nixlore.dev>
References: <487177@nixpkgs.nixlore.dev> <487177.patch.4b067448c5c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487177#discussion_r3073428446
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goofcord/node-modules.nix b/pkgs/by-name/go/goofcord/node-modules.nix
> @@ -0,0 +1,59 @@
> [...]
> +  outputHash =
> +    {
> +      x86_64-linux = "sha256-EEl+hrdMR6z1PAy+uIhl2UYtajXWiUQMQxIfYpMRw6Y=";
> +      aarch64-linux = "sha256-ba+j8FGKNH3Mpql7xvLgHHuJxDGVlZ+TeZ3Oxsw3ot4=";
> +    }
> +    .${stdenv.hostPlatform.system} or (throw "Unsupported system ${stdenv.hostPlatform.system}");
> +  outputHashAlgo = "sha256";
> +  outputHashMode = "recursive";

```suggestion
```

We should also set some minimal meta or inherit it from the parent
