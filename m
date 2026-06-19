From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sublime4: drop openssl_1_1
Date: Fri, 19 Jun 2026 10:50:24 +0000
Message-ID: <531298.rc3441948322@nixpkgs.nixlore.dev>
In-Reply-To: <531298.rc3423786585@nixpkgs.nixlore.dev>
References: <531298@nixpkgs.nixlore.dev> <531298.rc3423786585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531298#discussion_r3441948322
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/sublime/4/common.nix b/pkgs/applications/editors/sublime/4/common.nix
> @@ -227,5 +228,9 @@ stdenv.mkDerivation (finalAttrs: {
>        "aarch64-linux"
>        "x86_64-linux"
>      ];
> +    problems.removal.message = "We have removed Python 3.3 package support ahead of upstream schedule but if you do not use any old packages, this should just work.";

Thanks for the issue link, I will subscribe to it. With the FIXME comment I don't mind reaching for workarounds that much.
