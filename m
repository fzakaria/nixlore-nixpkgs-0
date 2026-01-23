From: "heiterefahne" <heiterefahne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inav-configurator: 5.1.0 -> 9.0.0
Date: Fri, 23 Jan 2026 20:44:15 +0000
Message-ID: <482805.rc2722779355@nixpkgs.nixlore.dev>
In-Reply-To: <482805.rc2719083313@nixpkgs.nixlore.dev>
References: <482805@nixpkgs.nixlore.dev> <482805.rc2719083313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482805#discussion_r2722779355
X-GitHub-Login: heiterefahne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inav-configurator/package.nix b/pkgs/by-name/in/inav-configurator/package.nix
> @@ -27,24 +28,30 @@ stdenv.mkDerivation rec {
> [...]
>      gsettings-desktop-schemas
>      gtk3
>    ];
>  
> +  unpackPhase = ''
> +    unzip $src -d source
> +    cd source
> +  '';

> Nope, the GitHub web ui doesn't allow that. You can try shallow cloning the repo, but you cannot really get around having at least a shallow clone where you can test things.

Thanks for the tip and explanations. I just realised that the repo is only 3 or 4 gb so I just cloned it. I was just shocked when the download took a few minutes.

I think the code should be fine now.
