From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dte: init at 1.11.1
Date: Thu, 07 Aug 2025 13:02:19 +0000
Message-ID: <431127.rc2260257760@nixpkgs.nixlore.dev>
In-Reply-To: <431127.patch.ade672d6c77d@nixpkgs.nixlore.dev>
References: <431127@nixpkgs.nixlore.dev> <431127.patch.ade672d6c77d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431127#discussion_r2260257760
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dt/dte/package.nix b/pkgs/by-name/dt/dte/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "dte";
> +  version = "1.11.1";
> +
> +  src = fetchFromGitLab {
> +    owner = "craigbarnes";
> +    repo = "dte";
> +    tag = "v${finalAttrs.version}";

Why not use `rec` or `let..in`? `nix-update` should work with them just fine.
