From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neard: 0.19-unstable-2024-07-02 -> 0.20
Date: Tue, 30 Jun 2026 10:55:02 +0000
Message-ID: <534392.rc3498162719@nixpkgs.nixlore.dev>
In-Reply-To: <534392.rc3498126263@nixpkgs.nixlore.dev>
References: <534392@nixpkgs.nixlore.dev> <534392.rc3498126263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534392#discussion_r3498162719
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neard/package.nix b/pkgs/by-name/ne/neard/package.nix
> @@ -25,8 +25,8 @@ stdenv.mkDerivation {
>    src = fetchFromGitHub {
>      owner = "linux-nfc";
>      repo = "neard";
> -    rev = "a0a7d4d677800a39346f0c89d93d0fe43a95efad";
> -    hash = "sha256-6BgX7cJwxX+1RX3wU+HY/PIBgzomzOKemnl0SDLJNro=";
> +    tag = "v0.20";

Now the `v` prefix went missing. It does look important per https://github.com/linux-nfc/neard/tags.
