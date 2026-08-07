From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hayabusa-sec: 3.7.0-unstable-2025-12-02 -> 4.0.0
Date: Fri, 07 Aug 2026 15:59:49 +0000
Message-ID: <549889.rc3737061667@nixpkgs.nixlore.dev>
In-Reply-To: <549889.patch.29664ad739af@nixpkgs.nixlore.dev>
References: <549889@nixpkgs.nixlore.dev> <549889.patch.29664ad739af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549889#discussion_r3737061667
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hayabusa-sec/package.nix b/pkgs/by-name/ha/hayabusa-sec/package.nix
> @@ -31,15 +30,11 @@ rustPlatform.buildRustPackage {
>  
>    buildInputs = [
>      openssl
> -    rust-jemalloc-sys # transitive dependency via the hayabusa-evtx crate
> +    rust-jemalloc-sys

Why was the comment removed? If you'd like to remove the comment, that can be done in a separate commit.
