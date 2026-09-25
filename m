From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfetch: init at 1.0.1
Date: Fri, 25 Sep 2026 18:24:12 +0000
Message-ID: <566894.rc4107435080@nixpkgs.nixlore.dev>
In-Reply-To: <566894.patch.9f39b86cf47f@nixpkgs.nixlore.dev>
References: <566894@nixpkgs.nixlore.dev> <566894.patch.9f39b86cf47f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566894#discussion_r4107435080
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xf/xfetch/package.nix b/pkgs/by-name/xf/xfetch/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  };
> +
> +  sourceRoot = "${src.name}/xfetch";
> +
> +  cargoHash = lib.fakeHash;
> +
> +  meta = {
> +    description = "A fast, customizable system information fetch tool for the terminal";

```suggestion
    description = "Fast, customizable system information fetch tool for the terminal";
```
