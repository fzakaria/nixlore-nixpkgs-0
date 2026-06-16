From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openfoam: init at 2512
Date: Tue, 16 Jun 2026 17:06:23 +0000
Message-ID: <524003.rc3422620864@nixpkgs.nixlore.dev>
In-Reply-To: <524003.patch.f5686315ecfe@nixpkgs.nixlore.dev>
References: <524003@nixpkgs.nixlore.dev> <524003.patch.f5686315ecfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524003#discussion_r3422620864
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openfoam-unwrapped/package.nix b/pkgs/by-name/op/openfoam-unwrapped/package.nix
> @@ -0,0 +1,138 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "OpenFOAM is an open-source CFD toolkit for solving fluid flow, turbulence, heat transfer, chemical reactions, and multiphysics problems";
> +    homepage = "https://openfoam.com";
> +    license = lib.licenses.gpl3Plus;
> +    maintainers = with lib.maintainers; [ Zirconium419122 ];
> +    platforms = with lib.platforms; unix;

Seems to support Windows as well 
```suggestion
    platforms = with lib.platforms.all;
```
