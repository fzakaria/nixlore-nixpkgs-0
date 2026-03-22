From: "philocalyst" <philocalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flower: init at 0.0.1
Date: Sun, 22 Mar 2026 14:17:54 +0000
Message-ID: <492868.rc2971581377@nixpkgs.nixlore.dev>
In-Reply-To: <492868.rc2971266443@nixpkgs.nixlore.dev>
References: <492868@nixpkgs.nixlore.dev> <492868.rc2971266443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492868#discussion_r2971581377
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flower/package.nix b/pkgs/by-name/fl/flower/package.nix
> @@ -0,0 +1,146 @@
> [...]
> +  cmake,
> +  zlib,
> +  cacert,
> +}:
> +
> +let
> +  pname = "flower";
> +  version = "0.0.1";

It's an unofficial 0.0.1, unless @jyn514 knows different?
