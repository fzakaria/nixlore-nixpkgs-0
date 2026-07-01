From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bhash: init at 1.0.4
Date: Wed, 01 Jul 2026 09:07:29 +0000
Message-ID: <535490.rc3504614422@nixpkgs.nixlore.dev>
In-Reply-To: <535490.patch.260785329855@nixpkgs.nixlore.dev>
References: <535490@nixpkgs.nixlore.dev> <535490.patch.260785329855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535490#discussion_r3504614422
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bh/bhash/package.nix b/pkgs/by-name/bh/bhash/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "aluoty";
> +    repo = "bhash";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
One other thing I missed the first time
