From: "mrtnvgr" <mrtnvgr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spectralsuite: init at 2.2.0
Date: Sat, 22 Nov 2025 05:49:11 +0000
Message-ID: <463653.rc2552226984@nixpkgs.nixlore.dev>
In-Reply-To: <463653.rc2549152267@nixpkgs.nixlore.dev>
References: <463653@nixpkgs.nixlore.dev> <463653.rc2549152267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463653#discussion_r2552226984
X-GitHub-Login: mrtnvgr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spectralsuite/package.nix b/pkgs/by-name/sp/spectralsuite/package.nix
> @@ -0,0 +1,145 @@
> [...]
> +    libwebp
> +    libxkbcommon
> +    libepoxy
> +    sqlite
> +  ];
> +
> +  cmakeFlags = [
> +    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_JUCE" "${juce}")

`error: assertion '((lib).isString value)' failed`
