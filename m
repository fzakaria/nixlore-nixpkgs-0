From: "Joey574" <Joey574@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] asciipat: init at 1.7.0
Date: Wed, 28 Oct 2026 03:36:49 +0000
Message-ID: <578155.rc4396638331@nixpkgs.nixlore.dev>
In-Reply-To: <578155.rc4391600469@nixpkgs.nixlore.dev>
References: <578155@nixpkgs.nixlore.dev> <578155.rc4391600469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578155#discussion_r4396638331
X-GitHub-Login: Joey574
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asciipat/package.nix b/pkgs/by-name/as/asciipat/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  libxi,
> +  libpulseaudio,
> +  nix-update-script,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "asciipat";
> +  version = "1.7";

thank you for the help.
