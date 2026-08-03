From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.emerge: init at 2.8.1
Date: Mon, 03 Aug 2026 07:50:00 +0000
Message-ID: <546633.rc3702167069@nixpkgs.nixlore.dev>
In-Reply-To: <546633.patch.88d88d6c4c84@nixpkgs.nixlore.dev>
References: <546633@nixpkgs.nixlore.dev> <546633.patch.88d88d6c4c84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546633#discussion_r3702167069
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/emerge/default.nix b/pkgs/development/python-modules/emerge/default.nix
> @@ -0,0 +1,160 @@
> [...]
> +    ];
> +    dxf = [
> +      ezdxf
> +    ];
> +    gerber = [
> +      pygerber
> +    ];
> +    umfpack = [

maybe comment this whole `umfpack` list for now.
