From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] garage: enable on darwin, move to by-name
Date: Mon, 16 Nov 2026 05:10:05 +0000
Message-ID: <585360.rc4582181204@nixpkgs.nixlore.dev>
In-Reply-To: <585360.rc4570428312@nixpkgs.nixlore.dev>
References: <585360@nixpkgs.nixlore.dev> <585360.rc4570428312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585360#discussion_r4582181204
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/garage_1/package.nix b/pkgs/by-name/ga/garage_1/package.nix
> @@ -0,0 +1,7 @@
> +{ garage_2 }:
> +garage_2.override {
> +  version = "1.3.1";
> +  hash = "sha256-wkCnJmbulnhzwHvzdpzh9MRceOzmPdhOogffwhqNGPg=";
> +  cargoHash = "sha256-jfYe2A6zkVgTLrWBDbahICSKCRO3FwsBPNSVFapH0Rs=";
> +  eol = true;
> +}

Thanks, I made garage_1 a standalone package. I kept the platforms as-is because it builds on darwin and its tests pass there
