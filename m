From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] manticoresearch: 6.2.12 -> 15.1.0, add columnar
Date: Sun, 02 Nov 2025 02:16:59 +0000
Message-ID: <451922.rc2484100611@nixpkgs.nixlore.dev>
In-Reply-To: <451922.patch.82e93700b933@nixpkgs.nixlore.dev>
References: <451922@nixpkgs.nixlore.dev> <451922.patch.82e93700b933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451922#discussion_r2484100611
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/manticoresearch/columnar.nix b/pkgs/by-name/ma/manticoresearch/columnar.nix
> @@ -0,0 +1,160 @@
> [...]
> +    rev = libraryVersion;
> +    hash = "sha256-DnqixxvUltajZBBs/kFHjIr6dFpYkgrKVoQJe3Rtfag=";
> +  };
> +  hnswlib = stdenv.mkDerivation (finalAttrs: {
> +    pname = "hnswlib";
> +    version = "d7bb3bb"; # see HNSW_GITHUB in columnar's cmake/GetHNSW.cmake
> +    src = fetchzip {
> +      url = "https://github.com/manticoresoftware/hnswlib/archive/d7bb3bb.zip";



We must use long hashes as short hashes are not suitable for long term storage.
