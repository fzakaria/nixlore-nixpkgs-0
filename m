From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mdbook-pandoc: init at 0.10.5
Date: Sun, 05 Oct 2025 01:22:05 +0000
Message-ID: <448587.rc2404229490@nixpkgs.nixlore.dev>
In-Reply-To: <448587.patch.44c73a56cfc9@nixpkgs.nixlore.dev>
References: <448587@nixpkgs.nixlore.dev> <448587.patch.44c73a56cfc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448587#discussion_r2404229490
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/md/mdbook-pandoc/package.nix b/pkgs/by-name/md/mdbook-pandoc/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +          "code_block_with_very_long_line_with_special_characters"
> +          "tests::css::css"
> +          "tests::definition_lists::dt_attributes"
> +          "tests::html::attach_id_to_div_of_stripped_html_elements"
> +          "tests::html::link_to_element_by_id"
> +          "tests::images::images"
> +        ]
> +        ++ lib.optional stdenv.buildPlatform.isDarwin "pandoc::tests::five_item_deep_list";

Shouldn't we use hostPlatform here?
