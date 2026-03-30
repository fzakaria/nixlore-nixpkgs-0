From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jai-jail: init at 0.3
Date: Mon, 30 Mar 2026 07:23:11 +0000
Message-ID: <504873.rc3008012007@nixpkgs.nixlore.dev>
In-Reply-To: <504873.rc3007971341@nixpkgs.nixlore.dev>
References: <504873@nixpkgs.nixlore.dev> <504873.rc3007971341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504873#discussion_r3008012007
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jai-jail/package.nix b/pkgs/by-name/ja/jai-jail/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "jai";
> +  version = "0.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "stanford-scs";
> +    repo = "jai";
> +    rev = "v0.2";

Instead of using a hardcoded version in `src`, we prefer deriving it from a variable.

Also `tag` is preferred if upstream does have one.
