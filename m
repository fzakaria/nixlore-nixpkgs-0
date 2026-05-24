From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocm-cli: init at 0.42.0
Date: Sun, 24 May 2026 04:55:40 +0000
Message-ID: <523457.rc3293920664@nixpkgs.nixlore.dev>
In-Reply-To: <523457.patch.c2b4997d4de8@nixpkgs.nixlore.dev>
References: <523457@nixpkgs.nixlore.dev> <523457.patch.c2b4997d4de8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523457#discussion_r3293920664
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oc/ocm-cli/package.nix b/pkgs/by-name/oc/ocm-cli/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  pname = "ocm-cli";
> +  version = "0.42.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "open-component-model";
> +    repo = "ocm";
> +    rev = "v${version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
