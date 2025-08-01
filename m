From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rnsh: init at 0.1.5
Date: Fri, 01 Aug 2025 13:58:35 +0000
Message-ID: <430126.rc2248063112@nixpkgs.nixlore.dev>
In-Reply-To: <430126.patch.40a1c2ea56bc@nixpkgs.nixlore.dev>
References: <430126@nixpkgs.nixlore.dev> <430126.patch.40a1c2ea56bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430126#discussion_r2248063112
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rn/rnsh/package.nix b/pkgs/by-name/rn/rnsh/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  version = "0.1.5";
> +
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "acehoss";
> +    repo = pname;
> +    rev = "release/v${version}";

```suggestion
    tag = "release/v${version}";
```
