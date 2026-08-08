From: "DiaxuDev" <DiaxuDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lambdock: init at 0.6.7
Date: Sat, 08 Aug 2026 11:07:45 +0000
Message-ID: <549891.rc3740552003@nixpkgs.nixlore.dev>
In-Reply-To: <549891.patch.848512a845cc@nixpkgs.nixlore.dev>
References: <549891@nixpkgs.nixlore.dev> <549891.patch.848512a845cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549891#discussion_r3740552003
X-GitHub-Login: DiaxuDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lambdock/package.nix b/pkgs/by-name/la/lambdock/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  src = fetchFromCodeberg {
> +    owner = "jjba23";
> +    repo = "lambdock";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
Using `tag` instead of `rev` when dealing with tags is preferred.
