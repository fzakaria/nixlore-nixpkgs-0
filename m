From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tux-manager: init at 1.0.8
Date: Fri, 17 Apr 2026 16:37:41 +0000
Message-ID: <510611.rc3101824334@nixpkgs.nixlore.dev>
In-Reply-To: <510611.patch.cc4f6fdfec10@nixpkgs.nixlore.dev>
References: <510611@nixpkgs.nixlore.dev> <510611.patch.cc4f6fdfec10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510611#discussion_r3101824334
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tux-manager/package.nix b/pkgs/by-name/tu/tux-manager/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "benapetr";
> +    repo = "TuxManager";
> +    tag = "v${version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
you will need to prefix with finalAttrs in a few spots though :)
