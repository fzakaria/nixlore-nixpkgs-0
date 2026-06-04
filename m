From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] okolors: adopt and touch up a bit
Date: Thu, 04 Jun 2026 22:01:25 +0000
Message-ID: <528075.rc3359135839@nixpkgs.nixlore.dev>
In-Reply-To: <528075.patch.2a61b37f41b6@nixpkgs.nixlore.dev>
References: <528075@nixpkgs.nixlore.dev> <528075.patch.2a61b37f41b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528075#discussion_r3359135839
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ok/okolors/package.nix b/pkgs/by-name/ok/okolors/package.nix
> @@ -2,26 +2,36 @@
> [...]
> +    updateScript = nix-update-script { };
> +  };
> +
> +  __structuredAttrs = true;
> +
>    meta = {
>      description = "Generate a color palette from an image using k-means clustering in the Oklab color space";
>      homepage = "https://github.com/Ivordir/Okolors";

I guess this should reflect the repo owner change too
