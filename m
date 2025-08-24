From: "jacobmichels" <jacobmichels@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-generate: 0.22.1 -> 0.23.5
Date: Sun, 24 Aug 2025 15:26:15 +0000
Message-ID: <436502.rc2296707523@nixpkgs.nixlore.dev>
In-Reply-To: <436502.patch.64c6f95374a2@nixpkgs.nixlore.dev>
References: <436502@nixpkgs.nixlore.dev> <436502.patch.64c6f95374a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436502#discussion_r2296707523
X-GitHub-Login: jacobmichels
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-generate/package.nix b/pkgs/by-name/ca/cargo-generate/package.nix
> @@ -12,24 +12,16 @@
> [...]
> -    sha256 = "sha256-iOZCSd6jF1OF7ScjpsMlvMjsFHyg6QJJ6qk0OxrARho=";
> +    sha256 = "sha256-h6WsTXPlJYoMZ6QDR99LQr5uV0ij8NC02ZEVhg/U+qc=";
>    };
>  
> -  cargoPatches = [
> -    (fetchpatch {
> -      name = "git2-version.patch";
> -      url = "https://github.com/cargo-generate/cargo-generate/commit/be2237177ee7ae996e2991189b07a5d211cd0d01.patch";

this PR landed, no need to patch anymore
