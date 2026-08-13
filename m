From: "marijanp" <marijanp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mcp-proxy-for-aws: init at v1.8.0
Date: Thu, 13 Aug 2026 17:23:54 +0000
Message-ID: <542430.rc3777585725@nixpkgs.nixlore.dev>
In-Reply-To: <542430.patch.7a909f0d41f3@nixpkgs.nixlore.dev>
References: <542430@nixpkgs.nixlore.dev> <542430.patch.7a909f0d41f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542430#discussion_r3777585725
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcp-proxy-for-aws/package.nix b/pkgs/by-name/mc/mcp-proxy-for-aws/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    hash = "sha256-l8SUe6yjO3D0vchmzrzs6HxJQbO62YICU3BkEr4NUSk=";
> +  };
> +
> +  build-system = [
> +    python3Packages.hatchling
> +  ];
> +
> +  dependencies = with python3Packages; [

```suggestion
  dependencies = with python3Packages; [
    awscrt
```

according to https://github.com/aws/mcp-proxy-for-aws/blob/v1.6.3/pyproject.toml#L21 it's a dependency
