From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdal: 2.8.4 -> 2.9.2
Date: Fri, 26 Sep 2025 16:38:36 +0000
Message-ID: <436159.rc2382911470@nixpkgs.nixlore.dev>
In-Reply-To: <436159.patch.5bee35852445@nixpkgs.nixlore.dev>
References: <436159@nixpkgs.nixlore.dev> <436159.patch.5bee35852445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436159#discussion_r2382911470
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdal/package.nix b/pkgs/by-name/pd/pdal/package.nix
> @@ -118,6 +120,9 @@ stdenv.mkDerivation (finalAttrs: {
>  
>      # Removed in GDAL 3.11
>      "pdal_io_gdal_writer_test"
> +
> +    # Require data to be downloaded from Internet
> +    "pdal_io_copc_reader_test"
>    ];

We can update the link above:
```
https://github.com/PDAL/PDAL/blob/bc46bc77f595add4a6d568a1ff923d7fe20f7e74/.github/workflows/linux.yml#L81
```
with
```
https://github.com/PDAL/PDAL/blob/2.9.2/.github/workflows/linux.yml#L81
```
