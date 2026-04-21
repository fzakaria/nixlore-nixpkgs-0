From: "rubdos" <rubdos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whisperfish: init at 0-unstable-2027-07-17
Date: Tue, 21 Apr 2026 19:15:07 +0000
Message-ID: <511123.rc3119790939@nixpkgs.nixlore.dev>
In-Reply-To: <511123.patch.23e96a06ceee@nixpkgs.nixlore.dev>
References: <511123@nixpkgs.nixlore.dev> <511123.patch.23e96a06ceee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511123#discussion_r3119790939
X-GitHub-Login: rubdos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/whisperfish/package.nix b/pkgs/by-name/wh/whisperfish/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +    qt5.qtbase
> +    qt5.qtdeclarative
> +    qt5.qtimageformats
> +    # qt5.qtkeychain
> +    qt5.qtmultimedia
> +    qt5.qtsvg
> +    qt5.qttools
> +    # qt5.qt-jdenticon

If you are building against our whisperfish-lib branch, which I assume you are, I believe this should actually build correctly against qt6 as well. I am a total Nix novice though, so feel send my comments back home.
