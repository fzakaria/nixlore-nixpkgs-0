From: "johnbenjaminlewis" <johnbenjaminlewis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gogcli: 0.11.0 -> 0.12.0
Date: Wed, 08 Apr 2026 16:37:14 +0000
Message-ID: <506056.rc3052804718@nixpkgs.nixlore.dev>
In-Reply-To: <506056.rc3051747609@nixpkgs.nixlore.dev>
References: <506056@nixpkgs.nixlore.dev> <506056.rc3051747609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506056#discussion_r3052804718
X-GitHub-Login: johnbenjaminlewis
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

Thanks for the feedback on my first contribution!

I added the specific date to keep the --version output accurate, but I understand the concern regarding r-ryantm. Would you prefer I change it to the 1970 placeholder to make future automated updates easier?
