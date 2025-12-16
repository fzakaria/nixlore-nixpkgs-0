From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdk-ciel: init at 2.3.1
Date: Tue, 16 Dec 2025 09:49:45 +0000
Message-ID: <470163.rc2622560957@nixpkgs.nixlore.dev>
In-Reply-To: <470163.rc2622205177@nixpkgs.nixlore.dev>
References: <470163@nixpkgs.nixlore.dev> <470163.rc2622205177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470163#discussion_r2622560957
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdk-ciel/package.nix b/pkgs/by-name/pd/pdk-ciel/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    zstandard
> +  ];
> +
> +  meta = {
> +    description = "Tool for managing Process Design Kits (PDKs) for ASIC and FPGA flows";
> +    homepage = "https://github.com/fossi-foundation/ciel";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ gonsolo ];

Done.
