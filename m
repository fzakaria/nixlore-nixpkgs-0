From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmuxPlugins.mkTmuxPlugin: support finalAttrs
Date: Sun, 04 Oct 2026 17:23:08 +0000
Message-ID: <554924.rc4178598739@nixpkgs.nixlore.dev>
In-Reply-To: <554924.rc3895691765@nixpkgs.nixlore.dev>
References: <554924@nixpkgs.nixlore.dev> <554924.rc3895691765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554924#discussion_r4178598739
X-GitHub-Login: RossSmyth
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

Ah I see. That's fine then.
