From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ziti: init at v1.5.4
Date: Tue, 15 Jul 2025 07:02:53 +0000
Message-ID: <425154.rc2206588702@nixpkgs.nixlore.dev>
In-Reply-To: <425154.patch.140b5c84c271@nixpkgs.nixlore.dev>
References: <425154@nixpkgs.nixlore.dev> <425154.patch.140b5c84c271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425154#discussion_r2206588702
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/ziti/package.nix b/pkgs/by-name/zi/ziti/package.nix
> @@ -0,0 +1,41 @@
> +{
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +}:
> +
> +buildGoModule rec {

```suggestion
buildGoModule (finalAttrs: {
```
Go builder now supports this kinda lambdas, prefer them over rec whenever possible
