From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-fast-export: 231118 -> 260405, fix pname
Date: Mon, 14 Sep 2026 20:45:25 +0000
Message-ID: <563146.rc4009430987@nixpkgs.nixlore.dev>
In-Reply-To: <563146.patch.31241d8bcf57@nixpkgs.nixlore.dev>
References: <563146@nixpkgs.nixlore.dev> <563146.patch.31241d8bcf57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563146#discussion_r4009430987
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-fast-export/package.nix b/pkgs/by-name/gi/git-fast-export/package.nix
> @@ -10,23 +10,16 @@
> [...]
> -  version = "231118";
> +  pname = "git-fast-export";
> +  version = "260405";
>  
>    src = fetchFromGitHub {
>      owner = "frej";
>      repo = "fast-export";
>      rev = "v${finalAttrs.version}";

we can update to tag here!
https://github.com/frej/fast-export/releases/tag/v260405
