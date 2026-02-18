From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustfetch: init at 0.2.0
Date: Wed, 18 Feb 2026 09:03:56 +0000
Message-ID: <491498.rc2821160831@nixpkgs.nixlore.dev>
In-Reply-To: <491498.patch.390455cdecac@nixpkgs.nixlore.dev>
References: <491498@nixpkgs.nixlore.dev> <491498.patch.390455cdecac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491498#discussion_r2821160831
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustfetch/package.nix b/pkgs/by-name/ru/rustfetch/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    homepage = "https://github.com/lemuray/rustfetch";
> +    license = lib.licenses.mit;
> +    platforms = [
> +      "x86_64-linux"
> +      "aarch64-linux"
> +      "x86_64-darwin"
> +      "aarch64-darwin"
> +    ];

```suggestion
    platforms = lib.platforms.all;
```
