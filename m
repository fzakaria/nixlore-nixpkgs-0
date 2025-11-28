From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amoebax: init at 0.2.1
Date: Fri, 28 Nov 2025 13:22:02 +0000
Message-ID: <465087.rc2571680485@nixpkgs.nixlore.dev>
In-Reply-To: <465087.patch.5c4dbcdb20c5@nixpkgs.nixlore.dev>
References: <465087@nixpkgs.nixlore.dev> <465087.patch.5c4dbcdb20c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465087#discussion_r2571680485
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amoebax/package.nix b/pkgs/by-name/am/amoebax/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +      You can play as Kim or Tom against six cute creatures controlled by the
> +      amoebas or you can play up to four players in a tournament to check out
> +      who is the amoebas' master.
> +    '';
> +    license = lib.licenses.gpl2Plus;
> +    mainProgram = "amoebax";
> +    maintainers = with lib.maintainers; [ colinsane ];

missing `platforms`
