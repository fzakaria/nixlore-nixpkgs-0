From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libremdb: init at 4.5.0
Date: Fri, 16 Oct 2026 15:23:11 +0000
Message-ID: <519187.rc4296275176@nixpkgs.nixlore.dev>
In-Reply-To: <519187.rc3243595090@nixpkgs.nixlore.dev>
References: <519187@nixpkgs.nixlore.dev> <519187.rc3243595090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519187#discussion_r4296275176
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libremdb/package.nix b/pkgs/by-name/li/libremdb/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +  meta = {
> +    description = "Free and open source IMDb frontend";
> +    longDescription = ''
> +      Privacy-respecting alternative frontend for IMDb, allowing users to browse
> +      movie and television information without ads or tracking.
> +    '';
> +    homepage = "https://libremdb.iket.me";
> +    changelog = "https://github.com/zyachel/libremdb/blob/main/CHANGELOG.md";

Using `releases/tag/${finalAttrs.src.tag}` gives the changelog for the current version, instead of the global one with everything in it
