From: "notaclementine" <notaclementine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lazyspotify: init at 0.5.1
Date: Thu, 28 May 2026 19:02:53 +0000
Message-ID: <524059.rc3320070955@nixpkgs.nixlore.dev>
In-Reply-To: <524059.rc3320040824@nixpkgs.nixlore.dev>
References: <524059@nixpkgs.nixlore.dev> <524059.rc3320040824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524059#discussion_r3320070955
X-GitHub-Login: notaclementine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lazyspotify/package.nix b/pkgs/by-name/la/lazyspotify/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +    '';
> +
> +    meta = {
> +      description = "Librespot daemon tailored for lazyspotify";
> +      mainProgram = "lazyspotify-librespot";
> +      license = lib.licenses.gpl3Plus;
> +    };
> +  });

I'm not sure it has any usage outside lazyspotify. It's a fork by the creator of lazyspotify with a custom patch specifically for his app, and it has 0 stars on GitHub. Should I still package it separately?
