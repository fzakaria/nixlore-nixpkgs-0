From: "chordtoll" <chordtoll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frodo4: init at 4.5
Date: Fri, 16 Jan 2026 06:32:05 +0000
Message-ID: <480501.rc2697175240@nixpkgs.nixlore.dev>
In-Reply-To: <480501.rc2696300196@nixpkgs.nixlore.dev>
References: <480501@nixpkgs.nixlore.dev> <480501.rc2696300196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480501#discussion_r2697175240
X-GitHub-Login: chordtoll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/frodo4/package.nix b/pkgs/by-name/fr/frodo4/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "frodo4";
> +  version = "4.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "cebix";
> +    repo = "frodo4";
> +    tag = "v${version}";

Got it! Saw both in various packages, good to know this is the recommended one!
