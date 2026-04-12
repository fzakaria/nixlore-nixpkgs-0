From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ramus: init at 2.0.2
Date: Sun, 12 Apr 2026 21:20:41 +0000
Message-ID: <500972.rc3070188019@nixpkgs.nixlore.dev>
In-Reply-To: <500972.patch.a39b911a0bb7@nixpkgs.nixlore.dev>
References: <500972@nixpkgs.nixlore.dev> <500972.patch.a39b911a0bb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500972#discussion_r3070188019
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/ramus/package.nix b/pkgs/by-name/ra/ramus/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +
> +    nativeBuildInputs = [
> +      gradle
> +      makeWrapper
> +    ];
> +
> +    mitmCache = gradle.fetchDeps {
> +      pkg = self;

```suggestion
      pkg = finalAttrs;
```
Can't we do that?
