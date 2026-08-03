From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.emerge: init at 2.8.1
Date: Mon, 03 Aug 2026 08:14:40 +0000
Message-ID: <546633.rc3702310881@nixpkgs.nixlore.dev>
In-Reply-To: <546633.rc3702113449@nixpkgs.nixlore.dev>
References: <546633@nixpkgs.nixlore.dev> <546633.rc3702113449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546633#discussion_r3702310881
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/emerge/default.nix b/pkgs/development/python-modules/emerge/default.nix
> @@ -0,0 +1,160 @@
> [...]
> +
> +  meta = {
> +    description = "Electromagnetic field computation program";
> +    homepage = "https://github.com/FennisRobert/EMerge";
> +    license = with lib.licenses; [
> +      cc0 # lib.py
> +      gpl2Plus # Gmsh-derived components
> +    ];

Ah, I only read [LICENSE](https://github.com/FennisRobert/EMerge/blob/a4431ef580f7f9adc90a9fff74b6b92edef70143/LICENSE#L14) and didn't check that, thanks.
