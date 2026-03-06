From: "KristijanZic" <KristijanZic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mono_repo: init at 6.6.3
Date: Fri, 06 Mar 2026 05:34:48 +0000
Message-ID: <491085.rc2893931272@nixpkgs.nixlore.dev>
In-Reply-To: <491085.rc2893215524@nixpkgs.nixlore.dev>
References: <491085@nixpkgs.nixlore.dev> <491085.rc2893215524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491085#discussion_r2893931272
X-GitHub-Login: KristijanZic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mono_repo/update.nix b/pkgs/by-name/mo/mono_repo/update.nix
> @@ -0,0 +1,61 @@
> [...]
> +}:
> +let
> +  name = "update-mono_repo";
> +  packageName = "mono_repo";
> +  packageDir = toString ./.;
> +in
> +writeShellApplication {
> +  inherit name;

This I'm not sure about. So the `pname` of the package will stay snake_case as per  https://github.com/NixOS/nixpkgs/blob/943ba5b1a58e68eb9a2c284ba6e3b30ebfe45abe/pkgs/README.md?plain=1#L425, should I therefore leave this as is or should I change it also to snake_case?
