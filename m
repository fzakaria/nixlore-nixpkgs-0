From: "mrtnvgr" <mrtnvgr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multimidicast: init at 1.4
Date: Sat, 16 Aug 2025 05:00:55 +0000
Message-ID: <432556.rc2280241131@nixpkgs.nixlore.dev>
In-Reply-To: <432556.rc2265683827@nixpkgs.nixlore.dev>
References: <432556@nixpkgs.nixlore.dev> <432556.rc2265683827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432556#discussion_r2280241131
X-GitHub-Login: mrtnvgr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/multimidicast/package.nix b/pkgs/by-name/mu/multimidicast/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    install -Dm 755 multimidicast -t $out/bin
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Sends and receives MIDI from Alsa sequencers over your network";
> +    homepage = "https://llg.cubic.org/tools/multimidicast";
> +    license = lib.licenses.free;

hi! any updates? :)
