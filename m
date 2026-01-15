From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib: 1.3.1 -> 1.3.1.2
Date: Thu, 15 Jan 2026 14:43:00 +0000
Message-ID: <480369.rc2694664467@nixpkgs.nixlore.dev>
In-Reply-To: <480369.rc2694657123@nixpkgs.nixlore.dev>
References: <480369@nixpkgs.nixlore.dev> <480369.rc2694657123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480369#discussion_r2694664467
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zlib/default.nix b/pkgs/development/libraries/zlib/default.nix
> @@ -36,11 +36,11 @@ stdenv.mkDerivation (finalAttrs: {
>      fetchurl {
>        urls = [
>          # This URL works for 1.2.13 only; hopefully also for future releases.
> -        "https://github.com/madler/zlib/releases/download/v${version}/zlib-${version}.tar.gz"
> +        "https://github.com/madler/zlib/archive/refs/tags/v${version}.tar.gz"

afaik the github download link is not fully documented, only the API one is (but it requires authentication). We should keep it therefore (just a change of the type of download - either release or tag)
