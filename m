From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nlohmann_json: add char8_t patch
Date: Tue, 14 Oct 2025 22:39:42 +0000
Message-ID: <450853.rc2430659102@nixpkgs.nixlore.dev>
In-Reply-To: <450853.patch.10ab50d9d0c5@nixpkgs.nixlore.dev>
References: <450853@nixpkgs.nixlore.dev> <450853.patch.10ab50d9d0c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450853#discussion_r2430659102
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nl/nlohmann_json/package.nix b/pkgs/by-name/nl/nlohmann_json/package.nix
> @@ -25,6 +25,15 @@ stdenv.mkDerivation (finalAttrs: {
>    };
>  
>    patches = [
> +    # Fix missing char8_t support
> +    # https://github.com/nlohmann/json/pull/4736
> +    (fetchpatch {
> +      name = "fix-char8_t.patch";
> +      url = "https://github.com/nlohmann/json/commit/34868f90149de02432ea758a29227a6ad74f098c.patch?full_index=1";

The commit 34868f90149de02432ea758a29227a6ad74f098c:  does not belong to any branch on this repository, shall we fetch the merge commit 756ca22ec5b0d89b5d107b4c30891d1293650c87 instead.
