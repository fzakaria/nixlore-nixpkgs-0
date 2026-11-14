From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] juicity-rs: init at 1.0.3
Date: Sat, 14 Nov 2026 07:04:50 +0000
Message-ID: <567485.rc4572119042@nixpkgs.nixlore.dev>
In-Reply-To: <567485.patch.f840a54a1686@nixpkgs.nixlore.dev>
References: <567485@nixpkgs.nixlore.dev> <567485.patch.f840a54a1686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567485#discussion_r4572119042
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/juicity-rs/package.nix b/pkgs/by-name/ju/juicity-rs/package.nix
> @@ -0,0 +1,105 @@
> [...]
> +      version = "v${version}";
> +    };
> +  };
> +
> +  __structuredAttrs = true;
> +
> +  meta = {
> +    description = "A QUIC-based proxy tool (Rust rewrite of juicity)";

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes

```suggestion
    description = "QUIC-based proxy tool";
```
