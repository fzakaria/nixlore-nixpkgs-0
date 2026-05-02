From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandora-launcher: init at 5.2.2
Date: Sat, 02 May 2026 16:24:37 +0000
Message-ID: <510425.rc3176898321@nixpkgs.nixlore.dev>
In-Reply-To: <510425.rc3176076777@nixpkgs.nixlore.dev>
References: <510425@nixpkgs.nixlore.dev> <510425.rc3176076777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510425#discussion_r3176898321
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pandora-launcher/package.nix b/pkgs/by-name/pa/pandora-launcher/package.nix
> @@ -0,0 +1,135 @@
> [...]
> +      "--prefix"
> +      "PATH"
> +      ":"
> +      (lib.makeBinPath runtimePrograms)
> +    ];
> +
> +  postBuild = ''
> +    wrapProgram $out/bin/pandora_launcher $makeWrapperArgs

Yes, but I can't do that right now I think (or should I use `readarray` for now?)
