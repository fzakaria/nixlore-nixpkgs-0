From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Datalad next unbreak
Date: Sun, 29 Nov 2026 18:54:24 +0000
Message-ID: <592601.rc4732701182@nixpkgs.nixlore.dev>
In-Reply-To: <592601.patch.fafa7ae2ef95@nixpkgs.nixlore.dev>
References: <592601@nixpkgs.nixlore.dev> <592601.patch.fafa7ae2ef95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592601#discussion_r4732701182
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datalad-next/default.nix b/pkgs/development/python-modules/datalad-next/default.nix
> @@ -104,18 +113,26 @@ buildPythonPackage {
>      "test_ls_file_collection_tarfile"
>      "test_push_wanted"
>      "test_transparent_decompression"

Keep the disabled tests sorted also (applies for all lists, generally)
