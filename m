From: "douzebis" <douzebis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototools: init at 0.2.0
Date: Mon, 08 Jun 2026 22:26:38 +0000
Message-ID: <525997.rc3376712598@nixpkgs.nixlore.dev>
In-Reply-To: <525997.rc3376659422@nixpkgs.nixlore.dev>
References: <525997@nixpkgs.nixlore.dev> <525997.rc3376659422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525997#discussion_r3376712598
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prototools/src.nix b/pkgs/by-name/pr/prototools/src.nix
> @@ -0,0 +1,10 @@
> [...]
> +}:
> +
> +fetchFromGitHub {
> +  owner = "ThalesGroup";
> +  repo = "prototools";
> +  tag = "prototext-v0.2.0";
> +  hash = "sha256-atZa25hjH9YE2nkEdZxleH4i+/ETE476TLOvQsm2wos=";
> +}

I disagree: fetchFromGitHub in nixpkgs explicitly supports tag as a first-class parameter alongside rev (see pkgs/build-support/fetchgithub/default.nix). nix-update-script also recognises tag for version bump automation. The build works correctly as-is.
