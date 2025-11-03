From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monaspace: refactor variants into separate packages
Date: Mon, 03 Nov 2025 02:28:54 +0000
Message-ID: <452315.rc2485184155@nixpkgs.nixlore.dev>
In-Reply-To: <452315.patch.8c5e02a568ec@nixpkgs.nixlore.dev>
References: <452315@nixpkgs.nixlore.dev> <452315.patch.8c5e02a568ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452315#discussion_r2485184155
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/monaspace/fonts.toml b/pkgs/by-name/mo/monaspace/fonts.toml
> @@ -0,0 +1,38 @@
> [...]
> +
> +[[fonts]]
> +hash = "sha256-cPAQBgrxIFXRjBRK9kvt3uYwewi5Lw/ryiwjUeVJWD4="
> +variant = "variable"
> +destination = "truetype"
> +
> +[[fonts]]
> +hash = "sha256-okhtInxOcIjS3A2w2q6f4EloMF7I8nBuD5aSreQr9bI="

This is the hash that I get when I try to build it. Please verify.
```suggestion
hash = "sha256-3/JOe+aSSA2vxnKHjSwkxukqNYMajsIuQ68IJvY07XI="
```
