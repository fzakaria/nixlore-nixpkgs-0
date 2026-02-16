From: "vdemeester" <vdemeester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raffi: 0.12.0 -> 0.20.0
Date: Mon, 16 Feb 2026 14:47:10 +0000
Message-ID: <490134.rc2812784112@nixpkgs.nixlore.dev>
In-Reply-To: <490134.rc2807844801@nixpkgs.nixlore.dev>
References: <490134@nixpkgs.nixlore.dev> <490134.rc2807844801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490134#discussion_r2812784112
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/raffi/package.nix b/pkgs/by-name/ra/raffi/package.nix
> @@ -3,32 +3,53 @@
> [...]
> +
> +  checkFlags = [
> +    "--skip=tests::test_read_config_from_reader"
> +    "--skip=tests::test_addons_config_parsing"
> +    "--skip=tests::test_config_without_general_section"
> +    "--skip=tests::test_general_config_parsing"
> +    "--skip=tests::test_partial_general_config"
> +  ];

Updated.. it was more than just `writableTmpDirAsHomeHook`. Created an issue on the raffi repo as well.
