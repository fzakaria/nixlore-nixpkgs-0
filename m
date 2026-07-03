From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isbntools: init at 4.3.29
Date: Fri, 03 Jul 2026 15:53:06 +0000
Message-ID: <511790.rc3520880123@nixpkgs.nixlore.dev>
In-Reply-To: <511790.patch.e8b6df7b6e60@nixpkgs.nixlore.dev>
References: <511790@nixpkgs.nixlore.dev> <511790.patch.e8b6df7b6e60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511790#discussion_r3520880123
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/is/isbntools/package.nix b/pkgs/by-name/is/isbntools/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  };
> +
> +  meta = {
> +    description = "Tools to validate, clean, transform, hyphenate and get metadata for ISBNs";
> +    homepage = "https://github.com/xlcnd/isbntools";
> +    changelog = "https://github.com/xlcnd/isbntools/releases/tag/v${finalAttrs.version}";
> +    platforms = with lib.platforms; linux ++ darwin ++ windows;
> +    license = with lib.licenses; [ lgpl3Plus ];

According to the license text in the repository, this is lgpl3Only, not plus.
