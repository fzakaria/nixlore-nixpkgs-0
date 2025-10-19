From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audit: disable asan test for auparse
Date: Sun, 19 Oct 2025 18:00:24 +0000
Message-ID: <449606.rc2443420928@nixpkgs.nixlore.dev>
In-Reply-To: <449606.rc2413265490@nixpkgs.nixlore.dev>
References: <449606@nixpkgs.nixlore.dev> <449606.rc2413265490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449606#discussion_r2443420928
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/audit/package.nix b/pkgs/by-name/au/audit/package.nix
> @@ -36,6 +36,11 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-NX0TWA+LtcZgbM9aQfokWv2rGNAAb3ksGqAH8URAkYM=";
>    };
>  
> +  patches = [

Implemented here: https://github.com/NixOS/nixpkgs/pull/453516

Considering the tests were just recently introduced, I don't think its worth it to add them to a jobset.
