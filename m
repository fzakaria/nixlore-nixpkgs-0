From: "hekazu" <hekazu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] siomon: init at 0.2.1
Date: Sun, 15 Mar 2026 15:00:20 +0000
Message-ID: <499549.rc2936859943@nixpkgs.nixlore.dev>
In-Reply-To: <499549.patch.52ac79fb1e34@nixpkgs.nixlore.dev>
References: <499549@nixpkgs.nixlore.dev> <499549.patch.52ac79fb1e34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499549#discussion_r2936859943
X-GitHub-Login: hekazu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/siomon/package.nix b/pkgs/by-name/si/siomon/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-OdMCY8/E+iKT4XCt4slgzhEefj3952vsc0X6L9mGXxU=";
> +  };
> +
> +  cargoHash = "sha256-qIdV2DxjuHbWXvMTUClz7CKqxXSmeF70C+flQTsuSIg=";
> +
> +  meta = {
> +    description = "A comprehensive Linux hardware information and real-time sensor monitoring tool. Single static binary, no runtime dependencies.";

```suggestion
    description = "Hardware information and real-time sensor monitoring tool for Linux";
```
Per the general requirements of [meta.description](https://nixos.org/manual/nixpkgs/stable/#var-meta-description), this should be one sentence not starting with an article.
