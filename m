From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tantivy: init at 0.25.1
Date: Sun, 14 Dec 2025 14:10:55 +0000
Message-ID: <470444.rc2617153404@nixpkgs.nixlore.dev>
In-Reply-To: <470444.patch.5432e1b39ca2@nixpkgs.nixlore.dev>
References: <470444@nixpkgs.nixlore.dev> <470444.patch.5432e1b39ca2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470444#discussion_r2617153404
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tantivy/default.nix b/pkgs/development/python-modules/tantivy/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +  #   inherit pname version;
> +  #   hash = "sha256-aKMxRpmn0Y/PM4tSuujORql93hEoo+R+M/pNt/cfJl4=";
> +  # };
> +  src = fetchFromGitHub {
> +    owner = "quickwit-oss";
> +    repo = "tantivy-py";
> +    tag = "v${version}";
> +    hash = "";

Did you push a wrong version
