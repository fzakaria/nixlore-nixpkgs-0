From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] snake: init at 0.1.0
Date: Fri, 13 Mar 2026 22:39:56 +0000
Message-ID: <499637.rc2934073443@nixpkgs.nixlore.dev>
In-Reply-To: <499637.patch.0b6a16c4f0fb@nixpkgs.nixlore.dev>
References: <499637@nixpkgs.nixlore.dev> <499637.patch.0b6a16c4f0fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499637#discussion_r2934073443
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snake/package.nix b/pkgs/by-name/sn/snake/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    description = "TUI snake game with menu, highscores, obstacles and adaptive terminal size";
> +    longDescription = ''
> +      A terminal snake game featuring an animated main menu, persistent
> +      highscores, periodic obstacles, adaptive field size that adjusts to
> +      your terminal dimensions, and support for any keyboard layout
> +      (QWERTY, ЙЦУКЕН, QWERTZ, AZERTY, etc.).
> +    '';
> +    homepage = "https://github.com/imApeki/snake"\;

```suggestion
    homepage = "https://github.com/imApeki/snake";
```
