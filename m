From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jj-spr: init at 0-unstable-2026-07-28
Date: Sun, 01 Mar 2026 08:40:15 +0000
Message-ID: <495420.rc2868660712@nixpkgs.nixlore.dev>
In-Reply-To: <495420.patch.dc3071cf6b09@nixpkgs.nixlore.dev>
References: <495420@nixpkgs.nixlore.dev> <495420.patch.dc3071cf6b09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495420#discussion_r2868660712
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jj/jj-spr/package.nix b/pkgs/by-name/jj/jj-spr/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  nativeCheckInputs = [ jujutsu ];
> +  doCheck = false; # FIXME: https://github.com/LucioFranco/jj-spr/issues/102
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "The power tool for Jujutsu + GitHub workflows";

```suggestion
    description = "Power tool for Jujutsu + GitHub workflows";
```
