From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ortie: init at 2.1.0
Date: Wed, 12 Aug 2026 21:50:34 +0000
Message-ID: <551635.rc3770598225@nixpkgs.nixlore.dev>
In-Reply-To: <551635.patch.df40e64d8773@nixpkgs.nixlore.dev>
References: <551635@nixpkgs.nixlore.dev> <551635.patch.df40e64d8773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551635#discussion_r3770598225
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/ortie/package.nix b/pkgs/by-name/or/ortie/package.nix
> @@ -0,0 +1,105 @@
> [...]
> +  pname = "ortie";
> +  version = "2.1.0";
> +  cargoHash = "sha256-ZAW+Coyv1DVmF2HWr7CmFMtQT9hNaS+1koWoZCJ+Wsc=";
> +
> +  src = fetchFromGitHub {
> +    owner = "pimalaya";
> +    repo = "ortie";
> +    rev = "v2.1.0";

```suggestion
    tag = "v${finalAttrs.version}";
```
When it's available, `tag` is the preferred option.
