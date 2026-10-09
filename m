From: "aaravrav" <aaravrav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc4: init at 3.0.24-unstable-2026-10-07
Date: Fri, 09 Oct 2026 03:28:58 +0000
Message-ID: <558714.rc4226344770@nixpkgs.nixlore.dev>
In-Reply-To: <558714.rc4220534539@nixpkgs.nixlore.dev>
References: <558714@nixpkgs.nixlore.dev> <558714.rc4220534539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558714#discussion_r4226344770
X-GitHub-Login: aaravrav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vl/vlc4/package.nix b/pkgs/by-name/vl/vlc4/package.nix
> @@ -0,0 +1,553 @@
> [...]
> +
> +    export HOME="$testDir/home"
> +    export XDG_CACHE_HOME="$testDir/cache"
> +
> +    runVLC() {
> +      timeout --kill-after=5s 30s "$out/bin/cvlc" --ignore-config --no-dbus --no-media-library --dec-dev=none \
> +        "$@" vlc://quit 2>&1 | tee -a "$testDir/vlc.log"
> +    }

Please see my latest comment
