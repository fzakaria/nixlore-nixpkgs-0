From: "vincentbernat" <vincentbernat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ttl: init at 0.13.0
Date: Thu, 22 Jan 2026 05:44:59 +0000
Message-ID: <481313.rc2715388377@nixpkgs.nixlore.dev>
In-Reply-To: <481313.rc2711873519@nixpkgs.nixlore.dev>
References: <481313@nixpkgs.nixlore.dev> <481313.rc2711873519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481313#discussion_r2715388377
X-GitHub-Login: vincentbernat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/ttl/package.nix b/pkgs/by-name/tt/ttl/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  '';
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = {
> +    description = "Fast, modern traceroute with real-time TUI, per-hop stats, ASN/geo lookup, and ECMP detection";

Thanks, I have updated this!
