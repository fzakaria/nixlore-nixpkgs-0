From: "panasenco" <panasenco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] picasim: init at 1.4.0
Date: Tue, 14 Jul 2026 22:24:21 +0000
Message-ID: <538579.rc3583030549@nixpkgs.nixlore.dev>
In-Reply-To: <538579.rc3580061308@nixpkgs.nixlore.dev>
References: <538579@nixpkgs.nixlore.dev> <538579.rc3580061308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538579#discussion_r3583030549
X-GitHub-Login: panasenco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/picasim/package.nix b/pkgs/by-name/pi/picasim/package.nix
> @@ -0,0 +1,173 @@
> [...]
> +    homepage = "https://rowlhouse.co.uk/PicaSim/";
> +    description = "Flight simulator for radio-controlled planes";
> +    longDescription = ''
> +      PicaSim is a flight simulator for radio controlled aircraft.
> +      At the moment it concentrates mainly on gliders, but it has a few other aircraft too.
> +      The upstream license is PolyForm Noncommercial 1.0.0.
> +    '';
> +    license = lib.licenses.unfree; # PolyForm Noncommercial 1.0.0; nixpkgs lib.licenses has no polyformNoncommercial, so use unfree.

Removed comment :)
