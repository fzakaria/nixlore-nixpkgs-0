From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] losslesscut: 3.69.0 -> 3.70.1; fix update script; use dynamic patching
Date: Sun, 25 Oct 2026 21:20:45 +0000
Message-ID: <578801.rc4372478393@nixpkgs.nixlore.dev>
In-Reply-To: <578801.patch.bee187604a16@nixpkgs.nixlore.dev>
References: <578801@nixpkgs.nixlore.dev> <578801.patch.bee187604a16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578801#discussion_r4372478393
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/losslesscut/package.nix b/pkgs/by-name/lo/losslesscut/package.nix
> @@ -19,35 +19,16 @@ let
> [...]
> -    '';
> +    hash = "sha256-GT1oXlgg0uUdf171NRSXM5uZjetj7bRr3LgZQ8eLXK4=";
>    };
> 
>    patches = [
> -    # fixes a few things that try to guess whether it's a dev build
> -    ./undev.patch
> -    ./disable-update-check.patch

- files are now unused, should remove them
- this removes a change to the settings dialog that makes it clear that "check for updates" doesn't work. I'd like to keep that.
