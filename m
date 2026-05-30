From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] flatbuddy: init
Date: Sat, 30 May 2026 08:53:30 +0000
Message-ID: <520605.rc3328482039@nixpkgs.nixlore.dev>
In-Reply-To: <520605.patch.36c02c566d5a@nixpkgs.nixlore.dev>
References: <520605@nixpkgs.nixlore.dev> <520605.patch.36c02c566d5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520605#discussion_r3328482039
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flatbuddy/package.nix b/pkgs/by-name/fl/flatbuddy/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "flatbuddy";
> +  version = "0.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "tulilirockz";
> +    repo = "flatbuddy";
> +    rev = "297d2c22574c200c987eef1b0ab33933fd1bfe8b";

there is a newer commit available, consider upgrading to latest commit
