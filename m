From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] voiceio: init at 1.18.2
Date: Thu, 12 Nov 2026 22:16:45 +0000
Message-ID: <586055.rc4557054546@nixpkgs.nixlore.dev>
In-Reply-To: <586055.patch.c199a00ff92b@nixpkgs.nixlore.dev>
References: <586055@nixpkgs.nixlore.dev> <586055.patch.c199a00ff92b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586055#discussion_r4557054546
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/voiceio/package.nix b/pkgs/by-name/vo/voiceio/package.nix
> @@ -0,0 +1,132 @@
> [...]
> +      harfbuzz
> +      ibus
> +      libayatana-appindicator
> +      pango.out
> +    ])
> +    "--set"
> +    "VOICEIO_SYSTEM_PYTHON"
> +    "${systemPython}/bin/python3"

The fact that it expects a python executable with those dependencies installed suggests it's doing something weird and fragile. If you have the bandwidth, I'd suggest checking in with upstream to see why this is needed.
