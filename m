From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] watchyourlan: remove
Date: Wed, 25 Nov 2026 11:46:18 +0000
Message-ID: <592995.rc4694400273@nixpkgs.nixlore.dev>
In-Reply-To: <592995.patch.a65c6142c8fb@nixpkgs.nixlore.dev>
References: <592995@nixpkgs.nixlore.dev> <592995.patch.a65c6142c8fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592995#discussion_r4694400273
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -2924,6 +2924,7 @@ mapAliases {
>    wasm-bindgen-cli = wasm-bindgen-cli_0_2_130;
>    wasm-strip = throw "'wasm-strip' has been removed due to upstream deprecation. Use 'wabt' instead."; # Added 2025-11-06
>    wasynth = throw "'wasynth' has been removed as it was discontinued upstream."; # Added 2026-09-04
> +  watchyourlan = throw "watchyourlan has been removed as it is unmaintained upstream"; # Added 2026-11-25

```suggestion
  watchyourlan = throw "'watchyourlan' has been removed as it is unmaintained upstream"; # Added 2026-11-25
```
