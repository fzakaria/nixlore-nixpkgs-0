From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pebl: init at 2.3.0
Date: Sun, 01 Mar 2026 05:02:07 +0000
Message-ID: <495398.rc2868429946@nixpkgs.nixlore.dev>
In-Reply-To: <495398.patch.ed957037f559@nixpkgs.nixlore.dev>
References: <495398@nixpkgs.nixlore.dev> <495398.patch.ed957037f559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495398#discussion_r2868429946
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/pebl/package.nix b/pkgs/by-name/pe/pebl/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  version = "2.3.0";
> +  src = fetchFromGitHub {
> +    owner = "stmueller";
> +    repo = pname;
> +    rev = version;
> +    hash = "sha256-5BJUY4HHcWSzkPEuZRY9eguLJT5OTVMMqzzcnB9XSts=";
> +  };
> +  buildInputs = [

Nitpick: add a blank line between `src` and `buildInputs`.
