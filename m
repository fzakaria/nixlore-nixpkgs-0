From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.langchain-xai: disable failing test on aarch64-linux
Date: Sat, 19 Jul 2025 19:07:57 +0000
Message-ID: <426142.rc2217419043@nixpkgs.nixlore.dev>
In-Reply-To: <426142.patch.4c4de8ca210b@nixpkgs.nixlore.dev>
References: <426142@nixpkgs.nixlore.dev> <426142.patch.4c4de8ca210b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426142#discussion_r2217419043
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langchain-xai/default.nix b/pkgs/development/python-modules/langchain-xai/default.nix
> @@ -1,5 +1,6 @@
>  {
>    lib,
> +  stdenv,

```suggestion
  stdenvNoCC,
```
