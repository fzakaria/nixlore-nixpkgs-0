From: "inomish" <inomish@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lufus: init at 1.0.0b1.1
Date: Mon, 20 Apr 2026 14:26:02 +0000
Message-ID: <511467.rc3111377241@nixpkgs.nixlore.dev>
In-Reply-To: <511467.rc3111190109@nixpkgs.nixlore.dev>
References: <511467@nixpkgs.nixlore.dev> <511467.rc3111190109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511467#discussion_r3111377241
X-GitHub-Login: inomish
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lufus/package.nix b/pkgs/by-name/lu/lufus/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +  pname = "lufus";
> +  version = "1.0.1b1";
> +
> +  src = fetchFromGitHub {
> +    owner = "Hog185";
> +    repo = "Lufus";
> +    tag = "v${version}";
> +    sha256 = "sha256-eoSOP2fPTjpi0TeocjvBcP/2EvYhnH3wvXpgbyOXO2E=";

Some issues on upstream, should be resolved in a bit, also relates to https://github.com/NixOS/nixpkgs/pull/511467#pullrequestreview-4140639254
