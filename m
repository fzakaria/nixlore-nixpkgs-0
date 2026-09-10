From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] dnsvizor: init at 0-unstable-2026-09-12
Date: Thu, 10 Sep 2026 16:22:16 +0000
Message-ID: <559923.rc3981227729@nixpkgs.nixlore.dev>
In-Reply-To: <559923.patch.8850fdc68778@nixpkgs.nixlore.dev>
References: <559923@nixpkgs.nixlore.dev> <559923.patch.8850fdc68778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559923#discussion_r3981227729
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dn/dnsvizor/package.nix b/pkgs/by-name/dn/dnsvizor/package.nix
> @@ -0,0 +1,171 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "dnsvizor";
> +  version = "0-unstable-2026-08-07";
> +
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {

**remark:** apparently upstream is moving (at least the CI) to https://git.robur.coop/robur/dnsvizor. But they appear to keep Github in sync so far.
- https://github.com/robur-coop/dnsvizor/commit/40420904ea1d5bf1ca4cfa9b29c6f27ded07617c
- https://blog.robur.coop/articles/dnsvizor.html
