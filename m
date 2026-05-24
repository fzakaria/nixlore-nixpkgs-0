From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lensfun: update lens database
Date: Sun, 24 May 2026 10:57:06 +0000
Message-ID: <523491.rc3294301451@nixpkgs.nixlore.dev>
In-Reply-To: <523491.patch.f652ee501960@nixpkgs.nixlore.dev>
References: <523491@nixpkgs.nixlore.dev> <523491.patch.f652ee501960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523491#discussion_r3294301451
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/lensfun/package.nix b/pkgs/by-name/le/lensfun/package.nix
> @@ -1,28 +1,56 @@
> [...]
> +
> +        src = fetchFromGitHub {
> +          owner = "lensfun";
> +          repo = "lensfun";
> +          rev = "201da1a7433626a2a1ecd67e1f21a42fb17aa4a5";
> +          sha256 = "sha256-oQyqLrFSbdmvpm2dRuj2urlzokZyTTrkD5niioGhRtM=";
> +
> +          # used to generate `timestamp.txt` deterministically based on the latest commit timestamp

Can we do that in postFetch and than delete .git?
