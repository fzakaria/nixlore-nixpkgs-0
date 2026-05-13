From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprcap: init at 1.5.1
Date: Wed, 13 May 2026 19:58:08 +0000
Message-ID: <508733.rc3237087603@nixpkgs.nixlore.dev>
In-Reply-To: <508733.patch.7affadfc36ff@nixpkgs.nixlore.dev>
References: <508733@nixpkgs.nixlore.dev> <508733.patch.7affadfc36ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508733#discussion_r3237087603
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprcap/package.nix b/pkgs/by-name/hy/hyprcap/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +  strictDeps = true;
> +  pname = "hyprcap";
> +  version = "1.5.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "alonso-herreros";
> +    repo = "hyprcap";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
