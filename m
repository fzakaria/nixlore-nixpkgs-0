From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluffychat: 2.2.0 -> 2.3.1
Date: Wed, 26 Nov 2025 16:20:30 +0000
Message-ID: <465150.rc2565643563@nixpkgs.nixlore.dev>
In-Reply-To: <465150.rc2564052305@nixpkgs.nixlore.dev>
References: <465150@nixpkgs.nixlore.dev> <465150.rc2564052305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465150#discussion_r2565643563
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fluffychat/package.nix b/pkgs/by-name/fl/fluffychat/package.nix
> @@ -115,6 +117,16 @@ flutter335.buildFlutterApplication (
>          };
>      };
>  
> +    # Temporary fix for json deprecation error
> +    # https://github.com/juliansteenbakker/flutter_secure_storage/issues/965
> +    postPatch = ''
> +      cat linux/CMakeLists.txt

Yeah whoops sorry was debugging and missed during review will take care of it!
