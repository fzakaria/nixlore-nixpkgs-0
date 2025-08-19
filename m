From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lldap: lldap 0.6.1 -> 0.6.2
Date: Tue, 19 Aug 2025 17:40:32 +0000
Message-ID: <425918.rc2285916714@nixpkgs.nixlore.dev>
In-Reply-To: <425918.patch.0dfbbb561c72@nixpkgs.nixlore.dev>
References: <425918@nixpkgs.nixlore.dev> <425918.patch.0dfbbb561c72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425918#discussion_r2285916714
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/lldap/package.nix b/pkgs/by-name/ll/lldap/package.nix
> @@ -89,7 +89,10 @@ rustPlatform.buildRustPackage (
>        changelog = "https://github.com/lldap/lldap/blob/v${lldap.version}/CHANGELOG.md";
>        license = licenses.gpl3Only;
>        platforms = platforms.linux;
> -      maintainers = with maintainers; [ bendlas ];
> +      maintainers = with maintainers; [
> +        bendlas
> +        ibizaman

Welcome!
