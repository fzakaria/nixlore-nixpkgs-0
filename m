From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin.libcxx: 21.1.6+apple-sdk-26.5 -> 22.1.6+apple-sdk-27.0
Date: Sat, 10 Oct 2026 21:00:34 +0000
Message-ID: <567433.rc4239188760@nixpkgs.nixlore.dev>
In-Reply-To: <567433.patch.68d4b6e89aba@nixpkgs.nixlore.dev>
References: <567433@nixpkgs.nixlore.dev> <567433.patch.68d4b6e89aba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567433#discussion_r4239188760
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/by-name/li/libcxx/package.nix b/pkgs/os-specific/darwin/by-name/li/libcxx/package.nix
> @@ -1,16 +1,16 @@
>  {
> -  # Use the text-based stubs and headers from the latest SDK (currently 15.x). This is safe because
> +  # Use the text-based stubs and headers from the latest SDK (currently 27.x). This is safe because

nit: this seems to be a comment which is prone to rot. I'd drop the version instead.
