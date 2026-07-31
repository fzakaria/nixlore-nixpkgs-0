From: "paveg" <paveg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aqua: init at 2.62.2
Date: Fri, 31 Jul 2026 01:09:25 +0000
Message-ID: <546548.rc3687343409@nixpkgs.nixlore.dev>
In-Reply-To: <546548.rc3685818863@nixpkgs.nixlore.dev>
References: <546548@nixpkgs.nixlore.dev> <546548.rc3685818863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546548#discussion_r3687343409
X-GitHub-Login: paveg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aq/aqua/package.nix b/pkgs/by-name/aq/aqua/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +}:
> +
> +let
> +  mainProgram = "aqua";
> +in
> +buildGoModule (finalAttrs: {
> +  pname = "aqua";
> +  version = "2.62.1";

I'll update.
