From: "sincorchetes" <sincorchetes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] codelite: init at 18.5.0
Date: Tue, 06 Oct 2026 06:20:15 +0000
Message-ID: <570622.rc4192153613@nixpkgs.nixlore.dev>
In-Reply-To: <570622.rc4189237888@nixpkgs.nixlore.dev>
References: <570622@nixpkgs.nixlore.dev> <570622.rc4189237888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570622#discussion_r4192153613
X-GitHub-Login: sincorchetes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codelite/package.nix b/pkgs/by-name/co/codelite/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +  enableSFTP ? true,
> +  enableLLDB ? false,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "codelite";
> +  version = "18.5.0";
> +

Thanks for the feedback @coolcuber! I've split the changes into two separate commits and added `strictDeps` and `__structuredAttrs` as suggested.
