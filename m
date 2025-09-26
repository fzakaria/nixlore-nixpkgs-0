From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] storii: init at 0-unstable-2025-09-26
Date: Fri, 26 Sep 2025 21:03:57 +0000
Message-ID: <446398.rc2383493891@nixpkgs.nixlore.dev>
In-Reply-To: <446398.rc2383107971@nixpkgs.nixlore.dev>
References: <446398@nixpkgs.nixlore.dev> <446398.rc2383107971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446398#discussion_r2383493891
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/storii/package.nix b/pkgs/by-name/st/storii/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  buildGoModule,
> +  fetchFromGitHub,
> +  xorg,
> +}:
> +
> +buildGoModule rec {
> +  pname = "storii";
> +  version = "1.0.1";

Please see https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning, version should be `0-unstable-2025-09-26`.
