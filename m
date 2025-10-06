From: "nathanscully" <nathanscully@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nail-parquet: init at 1.6.5
Date: Mon, 06 Oct 2025 21:20:36 +0000
Message-ID: <449066.rc2408636984@nixpkgs.nixlore.dev>
In-Reply-To: <449066.rc2406314208@nixpkgs.nixlore.dev>
References: <449066@nixpkgs.nixlore.dev> <449066.rc2406314208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449066#discussion_r2408636984
X-GitHub-Login: nathanscully
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3695,6 +3695,7 @@ with pkgs;
>  
>    namespaced-openvpn = python3Packages.callPackage ../tools/networking/namespaced-openvpn { };
>  
> +

Thanks that was a miss when I originally added it to top-level before the linter spotted it. Will remove.
