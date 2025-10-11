From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tt-system-tools: init at 1.4.0
Date: Sat, 11 Oct 2025 03:06:17 +0000
Message-ID: <444748.rc2422434240@nixpkgs.nixlore.dev>
In-Reply-To: <444748.rc2422424784@nixpkgs.nixlore.dev>
References: <444748@nixpkgs.nixlore.dev> <444748.rc2422424784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444748#discussion_r2422434240
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/tt-system-tools/package.nix b/pkgs/by-name/tt/tt-system-tools/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +      }
> +  '';
> +
> +  meta = {
> +    description = "System tools for Tenstorrent cards";
> +    homepage = "https://github.com/tenstorrent/tt-system-tools";
> +    maintainers = with lib.maintainers; [ RossComputerGuy ];
> +    license = with lib.licenses; [ asl20 ];

Done
