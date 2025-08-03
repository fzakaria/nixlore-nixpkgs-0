From: "x123" <x123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ip2asn: init at 0.1.2
Date: Sun, 03 Aug 2025 12:26:34 +0000
Message-ID: <430592.rc2249954650@nixpkgs.nixlore.dev>
In-Reply-To: <430592.rc2249931353@nixpkgs.nixlore.dev>
References: <430592@nixpkgs.nixlore.dev> <430592.rc2249931353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430592#discussion_r2249954650
X-GitHub-Login: x123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ip/ip2asn/package.nix b/pkgs/by-name/ip/ip2asn/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    repo = "ip2asn";
> +    tag = "${finalAttrs.version}";
> +    hash = "sha256-2wuxBwllrkPdmmBCt7DPQ38E2k3igAjbICun51bhopY=";
> +  };
> +
> +  cargoHash = "sha256-fYg0aIU8usueMg6cMWUcwMIFCinHdm6H7k9ywZGYfg8=";
> +
> +  updateScript = nix-update-script { };

Fixed.
