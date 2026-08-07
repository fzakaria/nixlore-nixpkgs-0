From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hayabusa-sec: 3.7.0-unstable-2025-12-02 -> 4.0.0
Date: Fri, 07 Aug 2026 22:46:19 +0000
Message-ID: <549889.rc3739218383@nixpkgs.nixlore.dev>
In-Reply-To: <549889.rc3738254210@nixpkgs.nixlore.dev>
References: <549889@nixpkgs.nixlore.dev> <549889.rc3738254210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549889#discussion_r3739218383
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hayabusa-sec/package.nix b/pkgs/by-name/ha/hayabusa-sec/package.nix
> @@ -40,6 +39,7 @@ rustPlatform.buildRustPackage {
>    # Skipping individual checks causes failure as `--skip` flags
>    # end up passed to executing `hayabusa`
>    # > error: unexpected argument '--skip' found
> +

Just the blank line; noise in this context meaning "stuff added to the diff that doesn't need to be added to the diff"
