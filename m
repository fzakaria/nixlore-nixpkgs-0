From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastfetch-rs: init at 0.1.7
Date: Thu, 17 Jul 2025 11:43:48 +0000
Message-ID: <426063.rc2213116331@nixpkgs.nixlore.dev>
In-Reply-To: <426063.patch.253c652a0132@nixpkgs.nixlore.dev>
References: <426063@nixpkgs.nixlore.dev> <426063.patch.253c652a0132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426063#discussion_r2213116331
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fastfetch-rs/package.nix b/pkgs/by-name/fa/fastfetch-rs/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "liberodark";
> +    repo = "fastfetch-rs";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-7QM9iR55gR9oTQ21yZwu43btORbVmsEdiwoo+oLfce8=";
> +  };
> +
> +  useFetchCargoVendor = true;

```suggestion
```
Was necessary for backports to 24.11, which is at EOL now
