From: "gileri" <gileri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensoldat: unstable-2022-07-02 -> unstable-2024-04-21
Date: Thu, 16 Oct 2025 17:51:35 +0000
Message-ID: <452334.rc2436919579@nixpkgs.nixlore.dev>
In-Reply-To: <452334.rc2433983009@nixpkgs.nixlore.dev>
References: <452334@nixpkgs.nixlore.dev> <452334.rc2433983009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452334#discussion_r2436919579
X-GitHub-Login: gileri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opensoldat/package.nix b/pkgs/by-name/op/opensoldat/package.nix
> @@ -13,30 +13,40 @@
> [...]
> -      rev = "6c74d768d511663e026e015dde788006c74406b5";
> -      sha256 = "175gmkdccy8rnkd95h2zqldqfydyji1hfby8b1qbnl8wz4dh08mz";
> +      rev = "5f880cdee5b50168d9d4d79026623b5624af9e40";
> +      sha256 = "sha256-nRUg4L6gfzz9dCxGs4pr3Xr0DVcuKn6At82ALOgG8IQ=";
>      };
>  
> -    nativeBuildInputs = [ zip ];
> +    nativeBuildInputs = [ python314 ];

No reason, thought it was best practice to pin, but I guess not.
