From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustfetch: init at 0.2.0
Date: Wed, 18 Feb 2026 09:05:16 +0000
Message-ID: <491498.rc2821166446@nixpkgs.nixlore.dev>
In-Reply-To: <491498.patch.390455cdecac@nixpkgs.nixlore.dev>
References: <491498@nixpkgs.nixlore.dev> <491498.patch.390455cdecac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491498#discussion_r2821166446
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustfetch/package.nix b/pkgs/by-name/ru/rustfetch/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    tag = finalAttrs.version;
> +    hash = "sha256-gyWnahj1A+iXUQlQ1O1H1u7K5euYQOld9qWm99Vjaeg=";
> +  };
> +  cargoHash = "sha256-9atn5qyBDy4P6iUoHFhg+TV6Ur71fiah4oTJbBMeEy4=";
> +
> +  meta = {
> +    description = "CLI tool designed to fetch system information in the fastest and safest way possible";
> +    homepage = "https://github.com/lemuray/rustfetch";

```suggestion
    homepage = "https://github.com/lemuray/rustfetch";
    changelog = "https://github.com/lemuray/rustfetch/releases/tag/${finalAttrs.src.tag}"
```
