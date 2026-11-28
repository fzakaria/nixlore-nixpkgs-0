From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] benchmark: init at 1.10.0
Date: Sat, 28 Nov 2026 12:06:06 +0000
Message-ID: <440766.rc4726908292@nixpkgs.nixlore.dev>
In-Reply-To: <440766.rc4230455987@nixpkgs.nixlore.dev>
References: <440766@nixpkgs.nixlore.dev> <440766.rc4230455987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440766#discussion_r4726908292
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/benchmark/package.nix b/pkgs/by-name/be/benchmark/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "benchmark";
> +  version = "1.9.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "google";
> +    repo = "benchmark";
> +    rev = "v${finalAttrs.version}";

done
