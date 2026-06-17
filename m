From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetch: init at 2.1.0
Date: Wed, 17 Jun 2026 19:44:55 +0000
Message-ID: <532310.rc3430995514@nixpkgs.nixlore.dev>
In-Reply-To: <532310.patch.f73e79198fcd@nixpkgs.nixlore.dev>
References: <532310@nixpkgs.nixlore.dev> <532310.patch.f73e79198fcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532310#discussion_r3430995514
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fetch/package.nix b/pkgs/by-name/fe/fetch/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  version = "2.1.0";
> +  __structuredAttrs = true;
> +  strictDeps = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "areofyl";
> +    repo = "fetch";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
