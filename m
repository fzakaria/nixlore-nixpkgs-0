From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NixOS AMIs: send whole host public keys
Date: Tue, 23 Dec 2025 12:32:56 +0000
Message-ID: <442408.rc2643048659@nixpkgs.nixlore.dev>
In-Reply-To: <442408.rc2523139189@nixpkgs.nixlore.dev>
References: <442408@nixpkgs.nixlore.dev> <442408.rc2523139189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442408#discussion_r2643048659
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ec2-image.nix b/nixos/tests/ec2-image.nix
> @@ -0,0 +1,266 @@
> [...]
> +        """Create fake EC2 metadata directory structure with mock data"""
> +        metadata_dir = os.path.join(temp_dir.name, "ec2-metadata")
> +
> +        # Create directory structure
> +        os.makedirs(os.path.join(metadata_dir, "1.0", "meta-data", "public-keys", "0"), exist_ok=True)
> +        os.makedirs(os.path.join(metadata_dir, "latest", "api"), exist_ok=True)
> +
> +        # IMDS v1 endpoints (what fetch-ec2-metadata.sh actually fetches)

[Updated](https://github.com/NixOS/nixpkgs/compare/b889f0ba4ca825fb7eef29999f194fc1d7403277..e88783f9685a2e31e1da170d5e0b96220ec421ed) and added TODO for the latest version
