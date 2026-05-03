From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mystmd: 1.3.18 -> 1.8.3
Date: Sun, 03 May 2026 14:06:43 +0000
Message-ID: <511992.rc3178225165@nixpkgs.nixlore.dev>
In-Reply-To: <511992.patch.29bd4475ae60@nixpkgs.nixlore.dev>
References: <511992@nixpkgs.nixlore.dev> <511992.patch.29bd4475ae60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511992#discussion_r3178225165
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/my/mystmd/package.nix b/pkgs/by-name/my/mystmd/package.nix
> @@ -1,30 +1,98 @@
> [...]
>    pname = "mystmd";
> -  version = "1.3.18";
> +  version = "1.8.3";
> +in
> +stdenv.mkDerivation (finalAttrs: {
> +  inherit pname version;
> +
> +  strictDeps = true;

It looks like you can set `__structuredAttrs = true;` too.
