From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gocover-cobertura: 1.3.0 -> 1.4.0
Date: Thu, 14 Aug 2025 11:42:25 +0000
Message-ID: <433482.rc2276388760@nixpkgs.nixlore.dev>
In-Reply-To: <433482.rc2276371670@nixpkgs.nixlore.dev>
References: <433482@nixpkgs.nixlore.dev> <433482.rc2276371670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433482#discussion_r2276388760
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gocover-cobertura/package.nix b/pkgs/by-name/go/gocover-cobertura/package.nix
> @@ -6,17 +6,17 @@
> [...]
>      owner = "boumenot";
>      repo = "gocover-cobertura";
>      rev = "v${version}";
> -    sha256 = "sha256-Cxv1iuCYHSI0BFR1OLbeDIQfVLlMDxlTgU7ljpXWHjU=";
> +    sha256 = "sha256-9KYNK6YV+iYB5Mmporzzw0aYTPCanvX7JALoP72dMtU=";
>    };
>  
>    deleteVendor = true;

it's false by default, so it's better to remove the line entirely. except the bot doesn't follow the reviews
