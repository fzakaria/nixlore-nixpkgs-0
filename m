From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aseprite: 1.3.13 -> 1.3.16.1
Date: Sun, 28 Dec 2025 23:15:00 +0000
Message-ID: <474744.rc2649985068@nixpkgs.nixlore.dev>
In-Reply-To: <474744.rc2649954895@nixpkgs.nixlore.dev>
References: <474744@nixpkgs.nixlore.dev> <474744.rc2649954895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474744#discussion_r2649985068
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sk/skia-aseprite/update.sh b/pkgs/by-name/sk/skia-aseprite/update.sh
> @@ -1,6 +1,6 @@
>  #!/usr/bin/env nix-shell
>  #!nix-shell --pure -i bash
> -#!nix-shell -p cacert curl git jq nix-prefetch-git
> +#!nix-shell -p cacert curl git jq nix-prefetch-git nix

I just picked that file from your previous PR https://github.com/koffydrop/nixpkgs/commit/c8679e63380dc06439a2a3bc204279c8c1adc855

doesn't seem to be required
