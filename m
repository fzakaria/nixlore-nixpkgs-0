From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] criticalup: init at 1.6.0
Date: Fri, 14 Aug 2026 17:22:31 +0000
Message-ID: <551790.rc3785869298@nixpkgs.nixlore.dev>
In-Reply-To: <551790.patch.7a2f71971615@nixpkgs.nixlore.dev>
References: <551790@nixpkgs.nixlore.dev> <551790.patch.7a2f71971615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551790#discussion_r3785869298
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/criticalup/package.nix b/pkgs/by-name/cr/criticalup/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  __structuredAttrs = true;
> +  pname = "criticalup";
> +  version = "1.6.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "ferrocene";
> +    repo = "criticalup";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
Sorry I missed this the first time through, but if we're using a tagged revision, `tag` is the preferred reference.
