From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lito: init at 0.8.8
Date: Mon, 09 Nov 2026 20:17:53 +0000
Message-ID: <585553.rc4517506527@nixpkgs.nixlore.dev>
In-Reply-To: <585553.patch.0eee251e5ceb@nixpkgs.nixlore.dev>
References: <585553@nixpkgs.nixlore.dev> <585553.patch.0eee251e5ceb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585553#discussion_r4517506527
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lito/package.nix b/pkgs/by-name/li/lito/package.nix
> @@ -0,0 +1,126 @@
> [...]
> +    hash = "sha256-9aeEoT7M3hIXWylKLy4wKXnomSQII+Bftd94kWNm5pw=";
> +  };
> +  zstdSrc = fetchFromGitHub {
> +    owner = "facebook";
> +    repo = "zstd";
> +    rev = "f8745da6ff1ad1e7bab384bd1f9d742439278e99";
> +    hash = "sha256-tNFWIT9ydfozB8dWcmTMuZLCQmQudTFJIkSr0aG7S44=";
> +  };

Can we use `builtins.fromJson` instead

https://noogle.dev/f/builtins/fromJSON/
