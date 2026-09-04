From: "pta2002" <pta2002@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upbrr: init at 0.4.0
Date: Fri, 04 Sep 2026 09:58:37 +0000
Message-ID: <557438.rc3932901967@nixpkgs.nixlore.dev>
In-Reply-To: <557438.rc3916159384@nixpkgs.nixlore.dev>
References: <557438@nixpkgs.nixlore.dev> <557438.rc3916159384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557438#discussion_r3932901967
X-GitHub-Login: pta2002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upbrr/package.nix b/pkgs/by-name/up/upbrr/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +        version
> +        src
> +        sourceRoot
> +        ;
> +      pnpm = pnpm_11;
> +      fetcherVersion = 4;
> +      hash = "sha256-eMpoFe+TfD1MVQM4JrXrfgc4MNjkeDT3GAVXJ8sbp/A=";
> +    };

I understand your concerns here, I ended up not changing it because I was not sure how it would interact with the update script that also updates the subpackage (and in the packages I've touched this seems to be the most common pattern, but it seems like as you said `passthru` is pretty common as well), but of course I can change it if there's a stronger requirement for this.
