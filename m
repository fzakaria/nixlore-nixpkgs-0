From: "jceb" <jceb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sope: 5.12.2 -> 5.12.3, apply patch for CVE-2025-53603
Date: Sat, 23 Aug 2025 11:50:42 +0000
Message-ID: <427687.rc2295852011@nixpkgs.nixlore.dev>
In-Reply-To: <427687.rc2247495987@nixpkgs.nixlore.dev>
References: <427687@nixpkgs.nixlore.dev> <427687.rc2247495987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427687#discussion_r2295852011
X-GitHub-Login: jceb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sope/package.nix b/pkgs/by-name/so/sope/package.nix
> @@ -23,6 +23,9 @@ clangStdenv.mkDerivation rec {
>      hash = "sha256-GeJ1o8Juw7jm3/pkfuMqVpfMxKewU6hQmBoPmb0HgTc=";
>    };
>  
> +  patches = [ ./CVE-2025-53603.patch ];

I integrated the patch.
