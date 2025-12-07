From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add packages for seadrive-fuse, seadrive-gui
Date: Sun, 07 Dec 2025 09:00:59 +0000
Message-ID: <468353.rc2596173620@nixpkgs.nixlore.dev>
In-Reply-To: <468353.patch.21d814af4f2d@nixpkgs.nixlore.dev>
References: <468353@nixpkgs.nixlore.dev> <468353.patch.21d814af4f2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468353#discussion_r2596173620
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/seadrive-gui/package.nix b/pkgs/by-name/se/seadrive-gui/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "haiwen";
> +    repo = "seadrive-gui";
> +    rev = "v${version}";
> +    hash = "sha256-TAmLHoJmFZyGa0wMBBPBWYOOdBCiMBdVfrIBTCZ8Sig=";
> +  };
> +
> +  postPatch = [

`postPatch` is not an array, just use a script with two commands
