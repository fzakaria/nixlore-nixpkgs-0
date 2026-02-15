From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] treewide: move env variable(s) into env for structuredAttrs (H-J)
Date: Sun, 15 Feb 2026 20:09:58 +0000
Message-ID: <490081.rc2809897146@nixpkgs.nixlore.dev>
In-Reply-To: <490081.patch.2bf28837a19a@nixpkgs.nixlore.dev>
References: <490081@nixpkgs.nixlore.dev> <490081.patch.2bf28837a19a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490081#discussion_r2809897146
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/cilium-cli/package.nix b/pkgs/by-name/ci/cilium-cli/package.nix
> @@ -33,7 +33,7 @@ buildGoModule (finalAttrs: {
>  
>    # Required to workaround install check error:
>    # 2022/06/25 10:36:22 Unable to start gops: mkdir /homeless-shelter: permission denied
> -  HOME = "$TMPDIR";
> +  env.HOME = "$TMPDIR";

Same here.
