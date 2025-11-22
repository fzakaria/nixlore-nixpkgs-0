From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] winchecksec: init at 3.1.0
Date: Sat, 22 Nov 2025 04:53:43 +0000
Message-ID: <463906.rc2552106565@nixpkgs.nixlore.dev>
In-Reply-To: <463906.patch.589f25bdf7f7@nixpkgs.nixlore.dev>
References: <463906@nixpkgs.nixlore.dev> <463906.patch.589f25bdf7f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463906#discussion_r2552106565
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/winchecksec/package.nix b/pkgs/by-name/wi/winchecksec/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    repo = "winchecksec";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-KK0mQiPY/LNCcY4z1smpRjzyLhVcpm/k2ReCUB2hq1Y=";
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +    openssl

buildInputs
