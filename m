From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] losange: init at 0.10.1
Date: Wed, 03 Jun 2026 22:43:20 +0000
Message-ID: <526191.rc3352347966@nixpkgs.nixlore.dev>
In-Reply-To: <526191.rc3347986165@nixpkgs.nixlore.dev>
References: <526191@nixpkgs.nixlore.dev> <526191.rc3347986165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526191#discussion_r3352347966
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/losange/package.nix b/pkgs/by-name/lo/losange/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +    )
> +  '';
> +
> +  meta = {
> +    mainProgram = "losange";
> +    description = "A simple Stremio client for GNOME";
> +    homepage = "https://github.com/tymmesyde/Losange";
> +    license = lib.licenses.gpl3Only;

As long as `server.js` is not in the derivation output (which is what we distribute), `gpl3Only` should be fine, I guess?
