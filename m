From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmuxPlugins.mkTmuxPlugin: support finalAttrs
Date: Sat, 03 Oct 2026 16:10:43 +0000
Message-ID: <554924.rc4173867549@nixpkgs.nixlore.dev>
In-Reply-To: <554924.rc3895691765@nixpkgs.nixlore.dev>
References: <554924@nixpkgs.nixlore.dev> <554924.rc3895691765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554924#discussion_r4173867549
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -10,70 +10,61 @@
> [...]
> +        namePrefix ? "tmuxplugin-",
> +        src,
> +        unpackPhase ? "",
> +        configurePhase ? ":",
> +        buildPhase ? ":",
> +        addonInfo ? null,
> +        preInstall ? "",
> +        postInstall ? "",

Yeah if we change these then we get rebuilds. I'm happy to fix this in a follow up PR, but for now, I'd prefer to leave as is?
