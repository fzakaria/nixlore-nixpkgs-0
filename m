From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] hypr{launcher,pwcenter,toolkit,wire}: init at 0.1.0
Date: Wed, 22 Oct 2025 12:58:48 +0000
Message-ID: <453264.rc2452011075@nixpkgs.nixlore.dev>
In-Reply-To: <453264.rc2452000949@nixpkgs.nixlore.dev>
References: <453264@nixpkgs.nixlore.dev> <453264.rc2452000949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453264#discussion_r2452011075
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1206,7 +1205,6 @@ mapAliases {
>    hydron = throw "hydron has been removed as the project has been archived upstream since 2022 and is affected by a severe remote code execution vulnerability"; # Added 2024-08-03
>    hyenae = throw "hyenae has been removed because it fails to build and was unmaintained for 15 years"; # Added 2025-04-04
>    hyprgui = throw "hyprgui has been removed as the repository is deleted"; # Added 2024-12-27

> Or is re-adding the package an intended part of this PR?

My understanding is that this is the intent, yes.
