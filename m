From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdf-oxide: init at 0.3.32
Date: Fri, 17 Apr 2026 21:05:15 +0000
Message-ID: <510942.rc3103250555@nixpkgs.nixlore.dev>
In-Reply-To: <510942.patch.892294bfe1bb@nixpkgs.nixlore.dev>
References: <510942@nixpkgs.nixlore.dev> <510942.patch.892294bfe1bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510942#discussion_r3103250555
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdf-oxide/package.nix b/pkgs/by-name/pd/pdf-oxide/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    "pdf_oxide_cli"
> +    "-p"
> +    "pdf_oxide_mcp"
> +    "--bins"
> +  ];
> +
> +  __structuredAttrs = true;
> +  cargoHash = "sha256-0GCBraW4m7/3xUbt8wLrEle/9vn1nOtyNqIwfn19vN8=";

Let's move this below `sourceRoot`.
