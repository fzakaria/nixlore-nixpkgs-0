From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/nixos-containers: fix flake container eval
Date: Tue, 08 Sep 2026 11:16:32 +0000
Message-ID: <561227.rc3957309000@nixpkgs.nixlore.dev>
In-Reply-To: <561227.patch.b3f4821490c1@nixpkgs.nixlore.dev>
References: <561227@nixpkgs.nixlore.dev> <561227.patch.b3f4821490c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561227#discussion_r3957309000
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
> @@ -996,15 +996,37 @@ in
>  
>        assertions =
>          let
> +          mapAttrsOfSubmodule =

Function written for lib, but lib requires separate PR that we shouldn't block on, so inlining it first.
