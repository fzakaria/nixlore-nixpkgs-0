From: "trvorth" <trvorth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] voiceio: init at 1.18.2
Date: Thu, 12 Nov 2026 23:09:46 +0000
Message-ID: <586055.rc4557518770@nixpkgs.nixlore.dev>
In-Reply-To: <586055.rc4557020343@nixpkgs.nixlore.dev>
References: <586055@nixpkgs.nixlore.dev> <586055.rc4557020343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586055#discussion_r4557518770
X-GitHub-Login: trvorth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/voiceio/package.nix b/pkgs/by-name/vo/voiceio/package.nix
> @@ -0,0 +1,132 @@
> [...]
> +
> +  preFixup = ''
> +    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
> +  '';
> +
> +  passthru = {
> +    inherit systemPython;
> +  };

Carried over from upstream's own `nix/package.nix`. Nothing in the package or in nixpkgs consumes it, so I removed it in c7d03e20 to keep the package surface minimal.
