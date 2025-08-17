From: "oknyshuk" <oknyshuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protobuf-language-server: init at 0.1.1-unstable-2025-05-21
Date: Sun, 17 Aug 2025 17:19:58 +0000
Message-ID: <432820.rc2280956913@nixpkgs.nixlore.dev>
In-Reply-To: <432820.rc2272034741@nixpkgs.nixlore.dev>
References: <432820@nixpkgs.nixlore.dev> <432820.rc2272034741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432820#discussion_r2280956913
X-GitHub-Login: oknyshuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protobuf-language-server/package.nix b/pkgs/by-name/pr/protobuf-language-server/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    homepage = "https://github.com/lasorda/protobuf-language-server";
> +    license = with licenses; [
> +      asl20
> +      mit
> +    ];
> +    maintainers = with maintainers; [ olk ];
> +    platforms = platforms.all;
> +  };

Thanks for reviewing
