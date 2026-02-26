From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] music-assistant: replace all pre-compiled binaries, music-assistant: bring back airplay support
Date: Thu, 26 Feb 2026 02:30:22 +0000
Message-ID: <492341.rc2856563216@nixpkgs.nixlore.dev>
In-Reply-To: <492341.patch.c6be07d7b5a8@nixpkgs.nixlore.dev>
References: <492341@nixpkgs.nixlore.dev> <492341.patch.c6be07d7b5a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492341#discussion_r2856563216
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cliairplay/package.nix b/pkgs/by-name/cl/cliairplay/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +    zlib
> +  ];
> +
> +  meta = {
> +    description = "Command line interface for audio streaming to AirPlay 2 devices";
> +    homepage = "https://github.com/music-assistant/cliairplay";
> +    license = lib.licenses.gpl2Plus;
> +    maintainers = [ ];

You want it, you maintain it.
