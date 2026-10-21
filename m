From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ds4u: 0.1.1 -> 0.1.3, fix build
Date: Wed, 21 Oct 2026 21:40:20 +0000
Message-ID: <576902.rc4342262121@nixpkgs.nixlore.dev>
In-Reply-To: <576902.rc4342174934@nixpkgs.nixlore.dev>
References: <576902@nixpkgs.nixlore.dev> <576902.rc4342174934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576902#discussion_r4342262121
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ds/ds4u/package.nix b/pkgs/by-name/ds/ds4u/package.nix
> @@ -52,6 +53,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      openssl
>      systemd
>      hidapi
> +    # libgcc_s.so.1, needed by the Rust binary

Indeed, I changed it to include only # libgcc_s.so.1 for clarity. Thank you!
