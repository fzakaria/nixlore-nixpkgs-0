From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vicinae: 0.29.2 -> 0.30.0
Date: Wed, 11 Nov 2026 19:13:06 +0000
Message-ID: <585536.rc4542202023@nixpkgs.nixlore.dev>
In-Reply-To: <585536.rc4527778065@nixpkgs.nixlore.dev>
References: <585536@nixpkgs.nixlore.dev> <585536.rc4527778065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585536#discussion_r4542202023
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vicinae/package.nix b/pkgs/by-name/vi/vicinae/package.nix
> @@ -47,22 +49,76 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> +  # Whisper also supplies Parakeet and their shared ggml library.
> +  whisperSrc = fetchFromGitHub {
> +    owner = "ggml-org";
> +    repo = "whisper.cpp";
> +    rev = "v1.9.3";
> +    hash = "sha256-vro0I3t6IZ0lDJJjAveTkupLHKdVSaX4KhhWvwpya/g=";
> +  };

Yep, thats fine, it also cut the closure size down about ~50MiB as well.
