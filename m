From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] various: move to `pkgs/by-name`
Date: Tue, 13 Jan 2026 22:56:36 +0000
Message-ID: <479415.rc2688385586@nixpkgs.nixlore.dev>
In-Reply-To: <479415.patch.ff9c1e95f379@nixpkgs.nixlore.dev>
References: <479415@nixpkgs.nixlore.dev> <479415.patch.ff9c1e95f379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479415#discussion_r2688385586
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -585,6 +585,7 @@ mapAliases {
>    EmptyEpsilon = throw "'EmptyEpsilon' has been renamed to/replaced by 'empty-epsilon'"; # Converted to throw 2025-10-27
>    emulationstation = throw "emulationstation was removed due to numerous vulnerabilities in freeimage"; # Added 2025-10-23
>    emulationstation-de = throw "emulationstation-de was removed due to numerous vulnerabilities in freeimage"; # Added 2025-10-23
> +  enchant2 = enchant_2;

Please use `warnAlias` again.
