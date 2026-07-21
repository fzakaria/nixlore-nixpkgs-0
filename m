From: "truh" <truh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _3beans: init at 0-unstable-2026-06-17
Date: Tue, 21 Jul 2026 13:57:14 +0000
Message-ID: <528345.rc3622754659@nixpkgs.nixlore.dev>
In-Reply-To: <528345.rc3507466879@nixpkgs.nixlore.dev>
References: <528345@nixpkgs.nixlore.dev> <528345.rc3507466879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528345#discussion_r3622754659
X-GitHub-Login: truh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_3/_3beans/package.nix b/pkgs/by-name/_3/_3beans/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    repo = "3Beans";
> +    rev = "2fc156ca6e2067ac8e66fcb17052f05b163c36d8";
> +    hash = "sha256-DwzHZ/hM+dJUzKT4DGxD50vK+a54JbYyusO2LtpJATo=";
> +  };
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +    wxwidgets_3_3

My guess is that this works because you built it locally, so wxwidgets is in your store. Later if people fetch it from the cache they might not have (this version of) wxwidgets in their store.
