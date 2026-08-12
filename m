From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] criticalup: init at 1.6.0
Date: Wed, 12 Aug 2026 21:43:31 +0000
Message-ID: <551790.rc3770558936@nixpkgs.nixlore.dev>
In-Reply-To: <551790.patch.7a2f71971615@nixpkgs.nixlore.dev>
References: <551790@nixpkgs.nixlore.dev> <551790.patch.7a2f71971615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551790#discussion_r3770558936
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/criticalup/package.nix b/pkgs/by-name/cr/criticalup/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  __structuredAttrs = true;
> +  pname = "criticalup";
> +  version = "1.6.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "ferrocene";
> +    repo = "criticalup";
> +    rev = "v" + finalAttrs.version;

```suggestion
    rev = "v${finalAttrs.version}";
```
This is another unwritten convention (since `finalAttrs.version` is a string anyway).
