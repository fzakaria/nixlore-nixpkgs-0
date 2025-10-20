From: "bugarela" <bugarela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quint: 0.25.1 -> 0.29.1
Date: Mon, 20 Oct 2025 12:37:35 +0000
Message-ID: <453700.rc2444891398@nixpkgs.nixlore.dev>
In-Reply-To: <453700.patch.3f4b707ea89f@nixpkgs.nixlore.dev>
References: <453700@nixpkgs.nixlore.dev> <453700.patch.3f4b707ea89f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453700#discussion_r2444891398
X-GitHub-Login: bugarela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quint/package.nix b/pkgs/by-name/qu/quint/package.nix
> @@ -9,11 +9,17 @@
> [...]
>  }:
>  
>  let
> -  version = "0.25.1";
> -  apalacheVersion = "0.47.2";
> +  version = "0.29.0";
> +  apalacheVersion = "0.50.3";
>    evaluatorVersion = "0.2.0";

Quint 0.29.0 uses evaluator 0.3.0 https://github.com/informalsystems/quint/blob/v0.29.0/quint/src/quintRustWrapper.ts#L31
```suggestion
  evaluatorVersion = "0.3.0";
```
