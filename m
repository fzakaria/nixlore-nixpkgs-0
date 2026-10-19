From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memogram: 0.5.0 -> 26.10.0
Date: Mon, 19 Oct 2026 07:04:45 +0000
Message-ID: <575603.rc4311120334@nixpkgs.nixlore.dev>
In-Reply-To: <575603.patch.ce124c05d521@nixpkgs.nixlore.dev>
References: <575603@nixpkgs.nixlore.dev> <575603.patch.ce124c05d521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575603#discussion_r4311120334
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/memogram/package.nix b/pkgs/by-name/me/memogram/package.nix
> @@ -1,30 +1,49 @@
> [...]
> -  buildGoModule,
> +  buildGo127Module,
>    fetchFromGitHub,
> +  gitMinimal,
>    nix-update-script,
>  }:
> -buildGoModule (finalAttrs: {
> +buildGo127Module (finalAttrs: {

We can get a cleaner diff if you use a `let ... in` binding.
