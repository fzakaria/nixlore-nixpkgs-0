From: "inomish" <inomish@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lufus: init at 1.0.0b1.1
Date: Mon, 20 Apr 2026 11:18:59 +0000
Message-ID: <511467.rc3110224402@nixpkgs.nixlore.dev>
In-Reply-To: <511467.rc3109420256@nixpkgs.nixlore.dev>
References: <511467@nixpkgs.nixlore.dev> <511467.rc3109420256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511467#discussion_r3110224402
X-GitHub-Login: inomish
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lufus/package.nix b/pkgs/by-name/lu/lufus/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +  fetchFromGitHub,
> +  makeWrapper,
> +  makeDesktopItem,
> +  copyDesktopItems,
> +}:
> +python313Packages.buildPythonPackage rec {
> +  pname = "lufus";
> +  version = "v1.0.1b1";

Thanks for the feedback, should be resolved now.
