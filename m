From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cai: init at 1.1.5-unstable-2026-06-05
Date: Mon, 19 Oct 2026 19:27:14 +0000
Message-ID: <532277.rc4317925303@nixpkgs.nixlore.dev>
In-Reply-To: <532277.patch.2b8a1f0842fb@nixpkgs.nixlore.dev>
References: <532277@nixpkgs.nixlore.dev> <532277.patch.2b8a1f0842fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532277#discussion_r4317925303
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cai/package.nix b/pkgs/by-name/ca/cai/package.nix
> @@ -0,0 +1,131 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Framework for AI Security";
> +    homepage = "https://github.com/aliasrobotics/cai";
> +    changelog = "https://github.com/aliasrobotics/cai/releases/tag/${finalAttrs.src.rev}";
> +    license = lib.licenses.mit;

```suggestion
    license = lib.licenses.unfree;
```
https://github.com/aliasrobotics/cai/blob/archive/LICENSE
