From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-webring: init at 2024-12-18, nixos/go-webring: init module
Date: Thu, 09 Oct 2025 16:12:28 +0000
Message-ID: <448026.rc2417282116@nixpkgs.nixlore.dev>
In-Reply-To: <448026.patch.4ac79e0ba333@nixpkgs.nixlore.dev>
References: <448026@nixpkgs.nixlore.dev> <448026.patch.4ac79e0ba333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448026#discussion_r2417282116
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/go-webring.nix b/nixos/tests/go-webring.nix
> @@ -0,0 +1,48 @@
> [...]
> +  { ... }:
> +
> +  let
> +    port = 3142;
> +  in
> +  {
> +    name = "go-webring";
> +    meta.maintainers = [ ];

Maybe you could add yourself as maintainer of this test?

```suggestion
  { pkgs, ... }:

  let
    port = 3142;
  in
  {
    name = "go-webring";
    meta.maintainers = pkgs.go-webring.meta.maintainers;
```
