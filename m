From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buttplug-lite: init at 2.5.5
Date: Sun, 05 Apr 2026 19:35:30 +0000
Message-ID: <507021.rc3037264294@nixpkgs.nixlore.dev>
In-Reply-To: <507021.rc3037261440@nixpkgs.nixlore.dev>
References: <507021@nixpkgs.nixlore.dev> <507021.rc3037261440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507021#discussion_r3037264294
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/buttplug-lite/package.nix b/pkgs/by-name/bu/buttplug-lite/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +        libX11
> +        libGL
> +        libxcb
> +        libxkbcommon
> +        wayland
> +      ]
> +    }
> +  '';

Yesnt. They are, but without libGL and wayland it wont run on my system. And the other ones are the X11 things that are likely needed for X11. I dont have X11 running on my system, so i have no real way of testing. 

But at least on wayland, libGl and wayland are hard requirements for this to run
