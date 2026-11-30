From: "tempergate" <tempergate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] far2l: Enable precise plugins selection
Date: Mon, 30 Nov 2026 19:07:07 +0000
Message-ID: <576158.rc4744078087@nixpkgs.nixlore.dev>
In-Reply-To: <576158.patch.94e0b8f4615c@nixpkgs.nixlore.dev>
References: <576158@nixpkgs.nixlore.dev> <576158.patch.94e0b8f4615c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576158#discussion_r4744078087
X-GitHub-Login: tempergate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/far2l/package.nix b/pkgs/by-name/fa/far2l/package.nix
> @@ -24,26 +23,172 @@
> [...]
>    neon,
> -  withPython ? false,
> +  gnutls,
> +  libtasn1,
> +  p11-kit,
> +
> +  # AWS
> +  aws-sdk-cpp,

Our latest revision do not use aws-sdk-cpp for s3, now it uses own implementation on neon
