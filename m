From: "marijanp" <marijanp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mcp-proxy-for-aws: init at v1.8.0
Date: Thu, 13 Aug 2026 17:15:59 +0000
Message-ID: <542430.rc3777534871@nixpkgs.nixlore.dev>
In-Reply-To: <542430.patch.7a909f0d41f3@nixpkgs.nixlore.dev>
References: <542430@nixpkgs.nixlore.dev> <542430.patch.7a909f0d41f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542430#discussion_r3777534871
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcp-proxy-for-aws/package.nix b/pkgs/by-name/mc/mcp-proxy-for-aws/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  pyproject = true;
> +  disabled = python3Packages.pythonOlder "3.10";
> +
> +  src = fetchFromGitHub {
> +    owner = "aws";
> +    repo = "mcp-proxy-for-aws";
> +    rev = "v${version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
