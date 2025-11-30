From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nh: meta rewrite
Date: Sun, 30 Nov 2025 10:41:35 +0000
Message-ID: <466437.rc2573576199@nixpkgs.nixlore.dev>
In-Reply-To: <466437.patch.24696305aa50@nixpkgs.nixlore.dev>
References: <466437@nixpkgs.nixlore.dev> <466437.patch.24696305aa50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466437#discussion_r2573576199
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nh/nh/package.nix b/pkgs/by-name/nh/nh/package.nix
> @@ -27,4 +27,20 @@ symlinkJoin {
>      wrapProgram $out/bin/nh \
>        --prefix PATH : ${lib.makeBinPath runtimeDeps}
>    '';
> +
> +  meta = {
> +    inherit (nh-unwrapped.meta)

```suggestion
    inherit (unwrapped.meta)
```
to be consistent
