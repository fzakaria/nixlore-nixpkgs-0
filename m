From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] the-island-of-linux: init at 1.1.3
Date: Thu, 10 Dec 2026 09:27:01 +0000
Message-ID: <600246.rc4870109681@nixpkgs.nixlore.dev>
In-Reply-To: <600246.patch.bffe547cbff9@nixpkgs.nixlore.dev>
References: <600246@nixpkgs.nixlore.dev> <600246.patch.bffe547cbff9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600246#discussion_r4870109681
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210092701.brLUQnhB1SlpHVxq7g19bE906o2p6hTwq5oI7X6_37U@z>

> diff --git a/pkgs/by-name/th/the-island-of-linux/package.nix b/pkgs/by-name/th/the-island-of-linux/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +
> +  strictDeps = true;
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +    makeWrapper
> +    qt6.qtbase
> +  ];

Is there a particular reason why you don't use the `qt6.wrapQtAppsHook`? https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/qt.section.md
