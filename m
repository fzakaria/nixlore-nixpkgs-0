From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goal: init at 1.7.0
Date: Fri, 17 Apr 2026 15:49:51 +0000
Message-ID: <510789.rc3101558747@nixpkgs.nixlore.dev>
In-Reply-To: <510789.patch.9f035d2d7146@nixpkgs.nixlore.dev>
References: <510789@nixpkgs.nixlore.dev> <510789.patch.9f035d2d7146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510789#discussion_r3101558747
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goal/package.nix b/pkgs/by-name/go/goal/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  pname = "goal";
> +  version = "1.5.0";
> +  __structuredAttrs = true;
> +
> +  src = fetchFromCodeberg {
> +    owner = "anaseto";
> +    repo = "goal";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
