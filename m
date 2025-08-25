From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dsd,itpp: drop
Date: Mon, 25 Aug 2025 17:08:26 +0000
Message-ID: <436636.rc2298648528@nixpkgs.nixlore.dev>
In-Reply-To: <436636.patch.0da508a78bee@nixpkgs.nixlore.dev>
References: <436636@nixpkgs.nixlore.dev> <436636.patch.0da508a78bee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436636#discussion_r2298648528
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -768,6 +768,7 @@ mapAliases {
>    dotnetenv = throw "'dotnetenv' has been removed because it was unmaintained in Nixpkgs"; # Added 2025-07-11
>    downonspot = throw "'downonspot' was removed because upstream has been taken down by a cease and desist"; # Added 2025-01-25
>    dozenal = throw "dozenal has been removed because it does not compile and only minimal functionality"; # Added 2025-03-30
> +  dsd = throw "dsd has been removed, as it was broken"; # Added 2025-08-25

Maybe mention that is was abandoned upstream?
