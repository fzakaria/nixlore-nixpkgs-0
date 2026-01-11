From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audiosource: init at 1.4
Date: Sun, 11 Jan 2026 21:20:00 +0000
Message-ID: <473776.rc2680304151@nixpkgs.nixlore.dev>
In-Reply-To: <473776.rc2655147438@nixpkgs.nixlore.dev>
References: <473776@nixpkgs.nixlore.dev> <473776.rc2655147438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473776#discussion_r2680304151
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/audiosource/package.nix b/pkgs/by-name/au/audiosource/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +        lib.makeBinPath [
> +          python3
> +          android-tools
> +          pulseaudio
> +          coreutils
> +        ]
> +      }
> +  '';

Ah indeed 😄 I can't see a version number or flag in the source code. Guess no `versionCheckHook` for us :) This thread can be resolved
