From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dora-ssr: init at 1.9.2
Date: Sat, 05 Sep 2026 16:27:35 +0000
Message-ID: <559941.rc3941251002@nixpkgs.nixlore.dev>
In-Reply-To: <559941.rc3941245879@nixpkgs.nixlore.dev>
References: <559941@nixpkgs.nixlore.dev> <559941.rc3941245879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559941#discussion_r3941251002
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dora-ssr/package.nix b/pkgs/by-name/do/dora-ssr/package.nix
> @@ -0,0 +1,203 @@
> [...]
> +    alsa-lib
> +    libpulseaudio
> +    pipewire
> +    zlib
> +  ];
> +
> +  preBuild = ''
> +    export HOME="$TMPDIR/home"

btw one thing that helps me get better results is asking the agent to defend it's decisions with existing accepted patterns, this reduces review burden and makes the whole process smoother

this stuff is really good at crunching a bunch of code and find out patterns
