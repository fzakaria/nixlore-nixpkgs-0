From: "Hi-Timofey" <Hi-Timofey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jxscout: init at 0.9.4
Date: Mon, 02 Mar 2026 11:01:45 +0000
Message-ID: <490238.rc2871797255@nixpkgs.nixlore.dev>
In-Reply-To: <490238.rc2836094584@nixpkgs.nixlore.dev>
References: <490238@nixpkgs.nixlore.dev> <490238.rc2836094584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490238#discussion_r2871797255
X-GitHub-Login: Hi-Timofey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jx/jxscout/package.nix b/pkgs/by-name/jx/jxscout/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  prettier,
> +  bun,
> +  nodejs,
> +}:
> +
> +buildGoModule rec {
> +  pname = "jxscout";
> +  version = "0.9.4";

that quirk is interesting. Hope I did it right in new version
