From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvpn3: 25 -> 27
Date: Mon, 25 May 2026 10:21:37 +0000
Message-ID: <503803.rc3297524083@nixpkgs.nixlore.dev>
In-Reply-To: <503803.rc3295251618@nixpkgs.nixlore.dev>
References: <503803@nixpkgs.nixlore.dev> <503803.rc3295251618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503803#discussion_r3297524083
X-GitHub-Login: SuperSandro2000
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

You probably still have the old hash cached on your machine. Try emptying or invalidating the hash and see if you also get the new one.
