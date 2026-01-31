From: "Tukankamon" <Tukankamon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] earlyoom: 1.8.2 -> 1.9.0
Date: Sat, 31 Jan 2026 13:22:24 +0000
Message-ID: <483412.rc2749558439@nixpkgs.nixlore.dev>
In-Reply-To: <483412.rc2747299770@nixpkgs.nixlore.dev>
References: <483412@nixpkgs.nixlore.dev> <483412.rc2747299770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483412#discussion_r2749558439
X-GitHub-Login: Tukankamon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/earlyoom/package.nix b/pkgs/by-name/ea/earlyoom/package.nix
> @@ -13,33 +12,28 @@
> [...]
> -    hash = "sha256-HZ7llMNdx2u1a6loIFjXt5QNkYpJp8GqLKxDf9exuzE=";
> +    hash = "sha256-eNWg96+uQn/s+iBCm8TH26pXVVzBdqbeQxVP2t4W7YA=";
>    };
>  
>    outputs = [ "out" ] ++ lib.optionals withManpage [ "man" ];
>  
> -  patches = [
> -    ./0000-fix-dbus-path.patch

Ok, I added that patch
