From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tone3000: init at 0.0.12
Date: Sun, 11 Oct 2026 19:31:17 +0000
Message-ID: <571548.rc4242914207@nixpkgs.nixlore.dev>
In-Reply-To: <571548.r5484637150@nixpkgs.nixlore.dev>
References: <571548@nixpkgs.nixlore.dev> <571548.r5484637150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571548#discussion_r4242914207
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tone3000-bin/package.nix b/pkgs/by-name/to/tone3000-bin/package.nix
> @@ -0,0 +1,238 @@
> [...]
> +        test -s "$out/Library/Audio/Plug-Ins/CLAP/TONE3000.clap/Contents/MacOS/TONE3000"
> +        test -s "$out/Library/Audio/Plug-Ins/VST3/TONE3000.vst3/Contents/MacOS/TONE3000"
> +        test -s "$out/Library/Audio/Plug-Ins/VST3/TONE3000.vst3/Contents/Resources/moduleinfo.json"
> +      '';
> +
> +  meta = {
> +    mainProgram = "tone3000";
> +    description = "NAM and impulse-response loader integrated with TONE3000 (upstream binaries)";

Precising `upstream binaries` seems not necessary, as we already have `meta.sourceProvenance`
