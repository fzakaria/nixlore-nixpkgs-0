From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencc: patch CVE-2025-15536
Date: Thu, 22 Jan 2026 08:55:24 +0000
Message-ID: <482221.rc2715918525@nixpkgs.nixlore.dev>
In-Reply-To: <482221.rc2714563192@nixpkgs.nixlore.dev>
References: <482221@nixpkgs.nixlore.dev> <482221.rc2714563192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482221#discussion_r2715918525
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencc/package.nix b/pkgs/by-name/op/opencc/package.nix
> @@ -31,6 +31,11 @@ stdenv.mkDerivation rec {
>        url = "https://github.com/BYVoid/OpenCC/commit/72cae18cfe4272f2b11c9ec1c44d6af7907abcab.patch";
>        hash = "sha256-Cd95AsW/tLk2l8skxqfEfQUm0t23G4ocoirauwMbuwk=";
>      })
> +    # CVE-2025-15536
> +    (fetchpatch {
> +      url = "https://github.com/BYVoid/OpenCC/commit/345c9a50ab07018f1b4439776bad78a0d40778ec.patch";

Done, thank you!
