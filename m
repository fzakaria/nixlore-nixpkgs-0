From: "talal" <talal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] losange: init at 0.10.1
Date: Wed, 03 Jun 2026 22:45:44 +0000
Message-ID: <526191.rc3352355457@nixpkgs.nixlore.dev>
In-Reply-To: <526191.rc3347986165@nixpkgs.nixlore.dev>
References: <526191@nixpkgs.nixlore.dev> <526191.rc3347986165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526191#discussion_r3352355457
X-GitHub-Login: talal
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

Yeah, that's exactly it. `server.js` download by Losange when you run it for the first time. `server.js` does not exist in the derivation output.
