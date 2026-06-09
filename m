From: "colepearson27" <colepearson27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pathplanner: init at 2026.1.2
Date: Tue, 09 Jun 2026 22:18:42 +0000
Message-ID: <499329.rc3384193651@nixpkgs.nixlore.dev>
In-Reply-To: <499329.rc3383835326@nixpkgs.nixlore.dev>
References: <499329@nixpkgs.nixlore.dev> <499329.rc3383835326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499329#discussion_r3384193651
X-GitHub-Login: colepearson27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pathplanner/package.nix b/pkgs/by-name/pa/pathplanner/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    util-linux # For libblkid
> +    xz # For liblzma
> +  ];
> +
> +  configurePhase = ''
> +    runHook postConfigure
> +  '';
> +

My comments are the same as before, is there a specific reason, you want me to remove these lines? They are intentional, the package does not build without it. Specifically I need to not run a specific line from buildFlutterPackage which is not currently compatible with __structuredAttrs.
