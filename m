From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bloody-mouse-fix: init at 1.1
Date: Sun, 14 Jun 2026 14:43:20 +0000
Message-ID: <531667.rc3409707574@nixpkgs.nixlore.dev>
In-Reply-To: <531667.patch.2f63a12254d8@nixpkgs.nixlore.dev>
References: <531667@nixpkgs.nixlore.dev> <531667.patch.2f63a12254d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531667#discussion_r3409707574
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/bloody-mouse-fix/package.nix b/pkgs/by-name/bl/bloody-mouse-fix/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  version = "1.1";
> +
> +  src = fetchFromGitHub {
> +  owner = "ItsBenyaamin";
> +  repo = "linux_mouse_fix";
> +  rev = "v${version}";
> +  hash = "sha256-snz7y6mFXOUfu8mKaluLOm8pCKig8O+AF9cvIjHE0R0=";
> +};

you're already fetching the source from Github, don't bring it all here. remove everything but `Cargo.lock`, it's actually necessary here
