From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] squix: init at 0.4.0-beta
Date: Wed, 06 May 2026 21:08:21 +0000
Message-ID: <510711.rc3197506808@nixpkgs.nixlore.dev>
In-Reply-To: <510711.patch.49f5f323e942@nixpkgs.nixlore.dev>
References: <510711@nixpkgs.nixlore.dev> <510711.patch.49f5f323e942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510711#discussion_r3197506808
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/squix/package.nix b/pkgs/by-name/sq/squix/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  pname = "squix";
> +  version = "0.4.0-beta";
> +
> +  src = fetchFromGitHub {
> +    owner = "eduardofuncao";
> +    repo = "squix";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = v${finalAttrs.version}";
```
