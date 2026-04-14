From: "squat" <squat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fli: init at 0.8.4
Date: Tue, 14 Apr 2026 10:19:36 +0000
Message-ID: <509495.rc3078745564@nixpkgs.nixlore.dev>
In-Reply-To: <509495.rc3077715901@nixpkgs.nixlore.dev>
References: <509495@nixpkgs.nixlore.dev> <509495.rc3077715901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509495#discussion_r3078745564
X-GitHub-Login: squat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2314,6 +2326,8 @@ with pkgs;
>      binutils = binutils-unwrapped;
>    };
>  
> +  fli = with python3Packages; toPythonApplication fli;
> +

done! much nicer
