From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rke2: Use Go's native FIPS 140-3 compliance mode instead of BoringCrypto
Date: Tue, 05 May 2026 09:59:35 +0000
Message-ID: <506579.rc3187567227@nixpkgs.nixlore.dev>
In-Reply-To: <506579.rc3152686607@nixpkgs.nixlore.dev>
References: <506579@nixpkgs.nixlore.dev> <506579.rc3152686607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506579#discussion_r3187567227
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/rke2/builder.nix b/pkgs/applications/networking/cluster/rke2/builder.nix
> @@ -44,6 +44,9 @@ lib:
>  
>    # Testing dependencies
>    nixosTests,
> +
> +  # Override options
> +  fips140Mode ? "only",

That's even better, thanks for digging into this!
