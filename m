From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tone3000: init at 0.0.12
Date: Sun, 11 Oct 2026 19:49:26 +0000
Message-ID: <571548.rc4242972562@nixpkgs.nixlore.dev>
In-Reply-To: <571548.r5484637150@nixpkgs.nixlore.dev>
References: <571548@nixpkgs.nixlore.dev> <571548.r5484637150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571548#discussion_r4242972562
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tone3000-bin/package.nix b/pkgs/by-name/to/tone3000-bin/package.nix
> @@ -0,0 +1,238 @@
> [...]
> +        install -Dm755 TONE3000 "$out/bin/tone3000"
> +        install -Dm644 tone3000.png "$out/share/icons/hicolor/512x512/apps/tone3000.png"
> +        install -Dm755 TONE3000.clap "$out/lib/clap/TONE3000.clap"
> +        install -d "$out/lib/lv2" "$out/lib/vst3"
> +        cp -R TONE3000.lv2 "$out/lib/lv2/"
> +        cp -R TONE3000.vst3 "$out/lib/vst3/"
> +        install -d "$out/share/tone3000"
> +        cp -R factory-presets "$out/share/tone3000/"

On the standalone app, I am not able to find those presets when testing.
