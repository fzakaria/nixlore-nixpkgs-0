From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zensical: init at 0.0.15
Date: Sun, 09 Nov 2025 18:59:48 +0000
Message-ID: <460052.rc2508260488@nixpkgs.nixlore.dev>
In-Reply-To: <460052.patch.c254e73904c0@nixpkgs.nixlore.dev>
References: <460052@nixpkgs.nixlore.dev> <460052.patch.c254e73904c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460052#discussion_r2508260488
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zensical/package.nix b/pkgs/by-name/ze/zensical/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    '';
> +
> +  cargoDeps = rustPlatform.fetchCargoVendor {
> +    inherit src;
> +    hash = "sha256-ljNoAaqXAVbnF/9RbXdWvJAac8sh0W3v53YtgiNQEng=";
> +  };
> +
> +  nativeBuildInputs = [

this one's fine, Nixpkgs hooks aren't Python packages
