From: "kaynetik" <kaynetik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cadvisor: 0.56.2 -> 0.60.5
Date: Tue, 25 Aug 2026 13:53:22 +0000
Message-ID: <556225.rc3853673346@nixpkgs.nixlore.dev>
In-Reply-To: <556225.patch.5b857c8418dc@nixpkgs.nixlore.dev>
References: <556225@nixpkgs.nixlore.dev> <556225.patch.5b857c8418dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556225#discussion_r3853673346
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cadvisor/package.nix b/pkgs/by-name/ca/cadvisor/package.nix
> @@ -38,7 +38,7 @@ buildGoModule (finalAttrs: {
>      mainProgram = "cadvisor";
>      homepage = "https://github.com/google/cadvisor";
>      license = lib.licenses.asl20;
> -    maintainers = [ ];
> +    maintainers = [ lib.maintainers.lukas-sgx ];

Good catch. 

This was actually news to me that we have over 5k packages without maintainers.
