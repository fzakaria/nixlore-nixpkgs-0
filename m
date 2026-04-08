From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gogcli: 0.11.0 -> 0.12.0
Date: Wed, 08 Apr 2026 13:46:54 +0000
Message-ID: <506056.rc3051762065@nixpkgs.nixlore.dev>
In-Reply-To: <506056.rc3051747609@nixpkgs.nixlore.dev>
References: <506056@nixpkgs.nixlore.dev> <506056.rc3051747609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506056#discussion_r3051762065
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gogcli/package.nix b/pkgs/by-name/go/gogcli/package.nix
> @@ -7,25 +7,28 @@
> [...]
> -  vendorHash = "sha256-WGRlv3UsK3SVBQySD7uZ8+FiRl03p0rzjBm9Se1iITs=";
> +  vendorHash = "sha256-8RKzJq4nlg7ljPw+9mtiv0is6MeVtkMEiM2UUdKPP3U=";
>  
>    subPackages = [ "cmd/gog" ];
>  
> +  # Committer date of tag v${version} (fixed per release for reproducible builds; update when bumping).
> +  gitCommitDate = "2026-03-09T05:52:34Z";
> +

This is because r-ryantm does not know how to update those, and if the date is only cosmetic (like just showing in --version), using a placeholder is perfectly fine.
