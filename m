From: "koibtw" <koibtw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rig: init at 0.7.1
Date: Mon, 15 Dec 2025 22:51:52 +0000
Message-ID: <458304.rc2621114856@nixpkgs.nixlore.dev>
In-Reply-To: <458304.patch.7b4743d93438@nixpkgs.nixlore.dev>
References: <458304@nixpkgs.nixlore.dev> <458304.patch.7b4743d93438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458304#discussion_r2621114856
X-GitHub-Login: koibtw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rl/rlib-rig/package.nix b/pkgs/by-name/rl/rlib-rig/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    repo = "rig";
> +    rev = "v${version}";
> +    hash = "sha256-APPc76DiJL5JjZi2jfvAx/7xHawK4H1K6uxFHBYLhIE=";
> +  };
> +
> +  cargoHash = "sha256-OXg9Xyv0L4KVQw5Gr6WRHeh4K6ozmj2//FPXVYaMhgU=";
> +
> +  doCheck = false;

```suggestion
  # reason for this here
  doCheck = false;
```
