From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-pretty: init at 0.3.0
Date: Sat, 12 Sep 2026 17:08:16 +0000
Message-ID: <562565.rc3996944327@nixpkgs.nixlore.dev>
In-Reply-To: <562565.patch.1b5faa424c60@nixpkgs.nixlore.dev>
References: <562565@nixpkgs.nixlore.dev> <562565.patch.1b5faa424c60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562565#discussion_r3996944327
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-pretty/package.nix b/pkgs/by-name/ca/cargo-pretty/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-6Nv/Yo2Z10YbEnqYGWwN3AxnJfv1aXPvn/JAcZ87Y4k=";
> +  };
> +
> +  cargoHash = "sha256-d9u8pyxzx+SNvQiCobTMul+KSuXMkGc//GAtBKIWd6k=";
> +
> +  meta = {
> +    description = "A cargo build wrapper with a live, animated status view";

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes

```suggestion
    description = "Cargo build wrapper with a live, animated status view";
```
