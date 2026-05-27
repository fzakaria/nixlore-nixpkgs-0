From: "inomish" <inomish@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] vinz: init at 1.0.0
Date: Wed, 27 May 2026 15:25:53 +0000
Message-ID: <524447.rc3311864731@nixpkgs.nixlore.dev>
In-Reply-To: <524447.r4373611489@nixpkgs.nixlore.dev>
References: <524447@nixpkgs.nixlore.dev> <524447.r4373611489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524447#discussion_r3311864731
X-GitHub-Login: inomish
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vinz/package.nix b/pkgs/by-name/vi/vinz/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    ln -s $out/bin/vinz $out/bin/vz
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "A highly interactive, true-color, 3D raymarching, procedural graphics engine for the terminal";
> +    homepage = "https://github.com";

The homepage is https://github.com/vinz-ux/VinZ, not just github.com
