From: "gunnihinn" <gunnihinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.asterix_decoder: init at 0.7.9
Date: Mon, 27 Oct 2025 20:42:00 +0000
Message-ID: <454494.rc2467021738@nixpkgs.nixlore.dev>
In-Reply-To: <454494.rc2453094560@nixpkgs.nixlore.dev>
References: <454494@nixpkgs.nixlore.dev> <454494.rc2453094560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454494#discussion_r2467021738
X-GitHub-Login: gunnihinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/asterix_decoder/default.nix b/pkgs/development/python-modules/asterix_decoder/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  buildInputs = [ expat ];
> +
> +  meta = with lib; {
> +    description = "ASTERIX decoder in Python";
> +    license = licenses.gpl2;
> +    homepage = "https://github.com/CroatiaControlLtd/asterix";
> +    maintainers = with maintainers; [ gthm ];
> +  };

Roger.
