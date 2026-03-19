From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add rust-based minecraft proxies
Date: Thu, 19 Mar 2026 07:46:33 +0000
Message-ID: <501025.rc2958376501@nixpkgs.nixlore.dev>
In-Reply-To: <501025.r3973337377@nixpkgs.nixlore.dev>
References: <501025@nixpkgs.nixlore.dev> <501025.r3973337377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501025#discussion_r2958376501
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/minecraft-rust-proxy/package.nix b/pkgs/by-name/mi/minecraft-rust-proxy/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "minecraft-rust-proxy";
> +  version = "1.0.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "Rumiko7125";
> +    repo = "minectaft_rust_proxy";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
