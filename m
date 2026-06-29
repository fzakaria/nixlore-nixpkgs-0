From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bhash: init at 1.0.4
Date: Mon, 29 Jun 2026 14:10:15 +0000
Message-ID: <535490.rc3492315786@nixpkgs.nixlore.dev>
In-Reply-To: <535490.patch.260785329855@nixpkgs.nixlore.dev>
References: <535490@nixpkgs.nixlore.dev> <535490.patch.260785329855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535490#discussion_r3492315786
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bh/bhash/package.nix b/pkgs/by-name/bh/bhash/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    owner = "aluoty";
> +    repo = "bhash";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-ebQGTTAam5tCpo7azvWstblouZS34YcrNvEu3UkYy+k=";
> +  };
> +
> +  nativeBuildInputs = [
> +    zig_0_16

```suggestion
    zig
```
Generally we prefer to keep packages up to date and only pin when necessary.
