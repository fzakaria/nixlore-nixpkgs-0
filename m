From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] djv: 2.0.8-unstable-2021-07-31 -> 3.1.1
Date: Fri, 31 Oct 2025 21:42:51 +0000
Message-ID: <455551.rc2482750419@nixpkgs.nixlore.dev>
In-Reply-To: <455551.patch.01c95078d95d@nixpkgs.nixlore.dev>
References: <455551@nixpkgs.nixlore.dev> <455551.patch.01c95078d95d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455551#discussion_r2482750419
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tl/tlrender/package.nix b/pkgs/by-name/tl/tlrender/package.nix
> @@ -0,0 +1,157 @@
> [...]
> +    owner = "darbyjohnston";
> +    repo = "tlRender";
> +    tag = finalAttrs.version;
> +    hash = "sha256-TxiDZtMvNmrV1FKXZnekCZHnr/eCWZlsP6VJRnaoWg4=";
> +  };
> +
> +  patches = [
> +    ./minizip-ng-4.patch

Consider adding a short comment providing context.
