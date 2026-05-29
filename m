From: "azban" <azban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvpn3: 25 -> 27
Date: Fri, 29 May 2026 22:36:28 +0000
Message-ID: <503803.rc3327235511@nixpkgs.nixlore.dev>
In-Reply-To: <503803.rc3295251618@nixpkgs.nixlore.dev>
References: <503803@nixpkgs.nixlore.dev> <503803.rc3295251618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503803#discussion_r3327235511
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openvpn3/package.nix b/pkgs/by-name/op/openvpn3/package.nix
> @@ -23,29 +25,42 @@
> [...]
> +  version = "27";
>  
>    src = fetchFromGitHub {
>      owner = "OpenVPN";
>      repo = "openvpn3-linux";
>      tag = "v${version}";
> -    hash = "sha256-Fme8OT49h2nZw5ypyeKdHlqv2Hk92LW2KVisd0jC66s=";
> +    hash = "sha256-H+QF0Z1IUKx2U0+V7KHaAd/AKbuJEKLIwqyK2srD8DM=";

I just tried this again with a fake hash and got the same hash that is committed.
