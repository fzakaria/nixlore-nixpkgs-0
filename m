From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.torch: 2.10.0 -> 2.11.0
Date: Mon, 23 Mar 2026 21:50:48 +0000
Message-ID: <502810.rc2977793694@nixpkgs.nixlore.dev>
In-Reply-To: <502810.patch.177911f865d8@nixpkgs.nixlore.dev>
References: <502810@nixpkgs.nixlore.dev> <502810.patch.177911f865d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502810#discussion_r2977793694
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/source/src.nix b/pkgs/development/python-modules/torch/source/src.nix
> @@ -4,13 +4,13 @@
>    fetchFromGitHub,
>    runCommand,
>  }:
> -assert version == "2.10.0";
> +assert version == "2.11.0";

`error: string '"2.10.0"' is not equal to string '"2.11.0"'`
