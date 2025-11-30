From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {ebtks,n3,inormalize}: update and fix build with CMake >= 4
Date: Sun, 30 Nov 2025 10:46:00 +0000
Message-ID: <464751.rc2573578043@nixpkgs.nixlore.dev>
In-Reply-To: <464751.patch.8f29f5abb64a@nixpkgs.nixlore.dev>
References: <464751@nixpkgs.nixlore.dev> <464751.patch.8f29f5abb64a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464751#discussion_r2573578043
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inormalize/package.nix b/pkgs/by-name/in/inormalize/package.nix
> @@ -11,38 +11,34 @@
> [...]
> +  version = "1.2.00-unstable-2023-01-19";
>  
>    src = fetchFromGitHub {
>      owner = "BIC-MNI";
>      repo = "inormalize";
> -    rev = "79cea9cdfe7b99abfd40afda89ab2253b596ad2f";
> -    sha256 = "1ahqv5q0ljvji99a5q8azjkdf6bgp6nr8lwivkqwqs3jm0k5clq7";
> +    rev = "4928e573165d76551c3d273ccf0c46f4fbab11fc";

Diff: https://github.com/BIC-MNI/inormalize/compare/79cea9cdfe7b99abfd40afda89ab2253b596ad2f...4928e573165d76551c3d273ccf0c46f4fbab11fc
