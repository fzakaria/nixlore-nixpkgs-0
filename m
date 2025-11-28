From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] partclone-utils: init at 0.4.3
Date: Fri, 28 Nov 2025 23:29:50 +0000
Message-ID: <466077.rc2572652196@nixpkgs.nixlore.dev>
In-Reply-To: <466077.rc2572646295@nixpkgs.nixlore.dev>
References: <466077@nixpkgs.nixlore.dev> <466077.rc2572646295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466077#discussion_r2572652196
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/partclone-utils/package.nix b/pkgs/by-name/pa/partclone-utils/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +  ...
> +}:
> +let
> +  pname = "partclone-utils";
> +  version = "0.4.3";
> +in
> +stdenv.mkDerivation {
> +  inherit pname version;

`finalAttrs` is the currently accepted pattern to recycle this information
