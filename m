From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llama-swap: 240 -> 248
Date: Mon, 10 Aug 2026 16:08:58 +0000
Message-ID: <547598.rc3751237229@nixpkgs.nixlore.dev>
In-Reply-To: <547598.patch.380716c1cbc4@nixpkgs.nixlore.dev>
References: <547598@nixpkgs.nixlore.dev> <547598.patch.380716c1cbc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547598#discussion_r3751237229
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -967,7 +967,7 @@ in
>    livekit = runTest ./networking/livekit.nix;
>    lix = runTest ./lix.nix;
>    lk-jwt-service = runTest ./matrix/lk-jwt-service.nix;
> -  llama-swap = runTest ./web-servers/llama-swap.nix;
> +  llama-swap = handleTest ./web-servers/llama-swap.nix { inherit runTest; };

handleTest is the old one, I don't think we should add any new usages of it.
