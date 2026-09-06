From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dora-ssr: init at 1.9.2
Date: Sun, 06 Sep 2026 10:55:04 +0000
Message-ID: <559941.rc3943724547@nixpkgs.nixlore.dev>
In-Reply-To: <559941.patch.4c3f836e1cdd@nixpkgs.nixlore.dev>
References: <559941@nixpkgs.nixlore.dev> <559941.patch.4c3f836e1cdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559941#discussion_r3943724547
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dora-ssr/package.nix b/pkgs/by-name/do/dora-ssr/package.nix
> @@ -0,0 +1,219 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "IppClub";
> +    repo = "Dora-SSR";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-b9M/OZmDeEOpMdJWSLwmk1bO1fhHYy/5ypKf/Jxb4YQ=";
> +  };
> +
> +  cargoDeps = rustPlatform.fetchCargoVendor {

Doesn't using cargoDepsHash here inherit cargoRoot?
