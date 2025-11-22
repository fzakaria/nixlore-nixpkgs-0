From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] winchecksec: init at 3.1.0
Date: Sat, 22 Nov 2025 03:50:15 +0000
Message-ID: <463906.rc2551951833@nixpkgs.nixlore.dev>
In-Reply-To: <463906.rc2551839207@nixpkgs.nixlore.dev>
References: <463906@nixpkgs.nixlore.dev> <463906.rc2551839207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463906#discussion_r2551951833
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/winchecksec/package.nix b/pkgs/by-name/wi/winchecksec/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  cmake,
> +  pe-parse,
> +  uthenticode,
> +  openssl,
> +  gtest,
> +}:
> +
> +stdenv.mkDerivation rec {

Thank you for the swift review! I also appreciate your including these tracking issues, as I was aware of both approaches but I didn't know when to prefer `finalAttrs` to `rec`.
