From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glitchtip: 6.1.8 -> 6.2.0
Date: Tue, 30 Jun 2026 22:45:44 +0000
Message-ID: <537198.rc3502243326@nixpkgs.nixlore.dev>
In-Reply-To: <537198.patch.4a121cc25a66@nixpkgs.nixlore.dev>
References: <537198@nixpkgs.nixlore.dev> <537198.patch.4a121cc25a66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537198#discussion_r3502243326
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glitchtip/package.nix b/pkgs/by-name/gl/glitchtip/package.nix
> @@ -46,8 +47,10 @@ let
>        duckdb
>        google-cloud-logging
>        granian
> +      gt_rust

```suggestion
      glitchtip-rust
```
