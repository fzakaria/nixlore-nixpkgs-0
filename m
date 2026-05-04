From: "Mr-Stoneman" <Mr-Stoneman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add zapp
Date: Mon, 04 May 2026 13:28:51 +0000
Message-ID: <515143.rc3181872731@nixpkgs.nixlore.dev>
In-Reply-To: <515143.rc3180576675@nixpkgs.nixlore.dev>
References: <515143@nixpkgs.nixlore.dev> <515143.rc3180576675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515143#discussion_r3181872731
X-GitHub-Login: Mr-Stoneman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/za/zapp/package.nix b/pkgs/by-name/za/zapp/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-0jmYOfuAfmq8vJvWww6WHjt1J5nRbDDFNFi/vN5ANk8=";
> +
> +  meta = {
> +    description = "Flash ZSA keyboards from your terminal";
> +    homepage = "https://github.com/zsa/zapp";
> +    license = lib.licenses.mit;

Ah Ty, I was a bit confused by the license but now it makes sense.
