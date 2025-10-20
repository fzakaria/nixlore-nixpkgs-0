From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zulip-term: 0.7.0 -> 0.7.0-unstable-2025-05-19
Date: Mon, 20 Oct 2025 18:31:54 +0000
Message-ID: <453570.rc2445798563@nixpkgs.nixlore.dev>
In-Reply-To: <453570.patch.ef69a993d6eb@nixpkgs.nixlore.dev>
References: <453570@nixpkgs.nixlore.dev> <453570.patch.ef69a993d6eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453570#discussion_r2445798563
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zu/zulip-term/package.nix b/pkgs/by-name/zu/zulip-term/package.nix
> @@ -29,24 +29,34 @@ with py.pkgs;
> [...]
>    };
>  
>    patches = [
>      ./pytest-executable-name.patch
>    ];
>  
>    nativeBuildInputs = with py.pkgs; [
> +    pythonRelaxDepsHook

```suggestion
  build-system = with py.pkgs; [
```
`pythonRelaxDeps` is automatically added
