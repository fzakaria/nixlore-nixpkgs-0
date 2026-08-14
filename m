From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] calamares-nixos-extensions: clean up config generation
Date: Fri, 14 Aug 2026 21:36:15 +0000
Message-ID: <536241.rc3787312525@nixpkgs.nixlore.dev>
In-Reply-To: <536241.rc3784626566@nixpkgs.nixlore.dev>
References: <536241@nixpkgs.nixlore.dev> <536241.rc3784626566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536241#discussion_r3787312525
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/nixos/main.py b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/nixos/main.py
> @@ -234,9 +234,8 @@
>      # If you want to use JACK applications, uncomment this
>      #jack.enable = true;
>  
> -    # use the example session manager (no others are packaged yet so this is enabled by default,
> -    # no need to redefine it in your config for now)
> -    #media-session.enable = true;
> +    # Use the WirePlumber session manager
> +    #wireplumber.enable = true;

Good point. I've opened a follow-up PR for that: https://github.com/NixOS/nixpkgs/pull/552797.
