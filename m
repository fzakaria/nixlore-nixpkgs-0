From: "heitorPB" <heitorPB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tcping-rs: init at 1.2.18
Date: Thu, 17 Jul 2025 13:40:45 +0000
Message-ID: <425909.rc2213384030@nixpkgs.nixlore.dev>
In-Reply-To: <425909.rc2212297126@nixpkgs.nixlore.dev>
References: <425909@nixpkgs.nixlore.dev> <425909.rc2212297126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425909#discussion_r2213384030
X-GitHub-Login: heitorPB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tc/tcping-rs/package.nix b/pkgs/by-name/tc/tcping-rs/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +}:
> +rustPlatform.buildRustPackage rec {
> +  pname = "tcping-rs";
> +  version = "1.2.18";
> +
> +  src = fetchFromGitHub {
> +    owner = "lvillis";
> +    repo = pname;

Got it. Changed the code.
