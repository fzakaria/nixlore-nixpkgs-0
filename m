From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plasma: add mobile
Date: Mon, 17 Nov 2025 14:48:25 +0000
Message-ID: <459790.rc2534386859@nixpkgs.nixlore.dev>
In-Reply-To: <459790.rc2534296991@nixpkgs.nixlore.dev>
References: <459790@nixpkgs.nixlore.dev> <459790.rc2534296991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459790#discussion_r2534386859
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/mobile/plasma-phonebook.nix b/pkgs/kde/mobile/plasma-phonebook.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Phone book for Plasma Mobile";
> +    mainProgram = "plasma-phonebook";
> +    homepage = "https://invent.kde.org/plasma-mobile/plasma-phonebook";
> +    # https://invent.kde.org/plasma-mobile/plasma-phonebook/-/commit/3ac27760417e51c051c5dd44155c3f42dd000e4f
> +    license = licenses.gpl3Plus;
> +    maintainers = [ ];

Added myself, but hopefully they will migrate into KDE gear eventually, where maintainers aren't explicitly defined :)
