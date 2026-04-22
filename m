From: "vokinn" <vokinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pesde: init at 0.7.3
Date: Wed, 22 Apr 2026 10:01:12 +0000
Message-ID: <512280.rc3123122971@nixpkgs.nixlore.dev>
In-Reply-To: <512280.rc3123025264@nixpkgs.nixlore.dev>
References: <512280@nixpkgs.nixlore.dev> <512280.rc3123025264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512280#discussion_r3123122971
X-GitHub-Login: vokinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/pesde/package.nix b/pkgs/by-name/pe/pesde/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  pname = "pesde";
> +  version = "0.7.3";
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "pesde-pkg";
> +    repo = "pesde";
> +    rev = "e57b4c2db9eaf295c8af998212f427ea039ed46e";

the tags use a format like `v0.7.3+registry.0.2.3` and there's no plain `v0.7.3` tag so I used the hash to avoid hardcoding the registry version
