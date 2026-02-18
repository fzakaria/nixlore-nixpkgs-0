From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustfetch: init at 0.2.0
Date: Wed, 18 Feb 2026 19:51:43 +0000
Message-ID: <491498.rc2824164664@nixpkgs.nixlore.dev>
In-Reply-To: <491498.patch.390455cdecac@nixpkgs.nixlore.dev>
References: <491498@nixpkgs.nixlore.dev> <491498.patch.390455cdecac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491498#discussion_r2824164664
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustfetch/package.nix b/pkgs/by-name/ru/rustfetch/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "rustfetch";
> +  version = "0.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "lemuray";
> +    repo = "rustfetch";
> +    tag = "v$finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
