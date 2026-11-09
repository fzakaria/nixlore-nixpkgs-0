From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] readest: update to 0.12.20, switch Linux builds to CEF and fix URI handling
Date: Mon, 09 Nov 2026 17:22:02 +0000
Message-ID: <574874.rc4515727719@nixpkgs.nixlore.dev>
In-Reply-To: <574874.patch.9c5bb14217a1@nixpkgs.nixlore.dev>
References: <574874@nixpkgs.nixlore.dev> <574874.patch.9c5bb14217a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574874#discussion_r4515727719
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/readest/package.nix b/pkgs/by-name/re/readest/package.nix
> @@ -1,159 +1,207 @@
> [...]
> +       "$sourceRoot/src-tauri/.cargo/config.toml"
> +  '';
>  
>    pnpmRoot = "../..";
>    pnpmDeps = fetchPnpmDeps {
>      inherit (finalAttrs) pname version src;
>      pnpm = pnpm_11;
>      fetcherVersion = 4;

Please regenerate the hash as well.

```suggestion
    fetcherVersion = 5;
```
