From: "manmatteo" <manmatteo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prover9: 2009-11A -> 2026-3K
Date: Thu, 23 Apr 2026 13:11:43 +0000
Message-ID: <502667.rc3131018263@nixpkgs.nixlore.dev>
In-Reply-To: <502667.rc3124090581@nixpkgs.nixlore.dev>
References: <502667@nixpkgs.nixlore.dev> <502667.rc3124090581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502667#discussion_r3131018263
X-GitHub-Login: manmatteo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prover9/package.nix b/pkgs/by-name/pr/prover9/package.nix
> @@ -1,74 +1,77 @@
> [...]
> -      Prover9 is a resolution/paramodulation automated theorem prover
> -      for first-order and equational logic. Prover9 is a successor of
> -      the Otter Prover. This is the LADR command-line version.
> -    '';
>      mainProgram = "prover9";
> -    platforms = lib.platforms.linux;
> +    platforms = lib.platforms.unix;
>      maintainers = [ ];

Sure, I can take care of it!
