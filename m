From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gnome-themes-extra: disable the GTK2 engine
Date: Wed, 30 Sep 2026 03:43:40 +0000
Message-ID: <568480.rc4140605131@nixpkgs.nixlore.dev>
In-Reply-To: <568480.rc4140577933@nixpkgs.nixlore.dev>
References: <568480@nixpkgs.nixlore.dev> <568480.rc4140577933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568480#discussion_r4140605131
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ev/everforest-gtk-theme/package.nix b/pkgs/by-name/ev/everforest-gtk-theme/package.nix
> @@ -28,7 +27,6 @@ stdenvNoCC.mkDerivation {
>    ];
>  
>    buildInputs = [

Of course, not sure how I overlooked this.
