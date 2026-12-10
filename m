From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/activation: warn about deprecated activation scripts
Date: Thu, 10 Dec 2026 15:50:16 +0000
Message-ID: <557322.rc4875082831@nixpkgs.nixlore.dev>
In-Reply-To: <557322.rc4875023601@nixpkgs.nixlore.dev>
References: <557322@nixpkgs.nixlore.dev> <557322.rc4875023601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557322#discussion_r4875082831
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
> @@ -46,6 +46,9 @@
>    - `clockenstein` replaces `gnome-calendar`, `unfold` replaces `file-roller`, `velocitty` replaces `gnome-terminal`, and `cinnamon-screenshot` replaces `gnome-screenshot`.
>    - `nemo-seahorse` is now a Nemo action instead of a Nemo extension. Install it directly with `environment.systemPackages` instead of overriding `nemo-with-extensions`.
>  
> +- Activation scripts (`system.activationScripts`) are deprecated and now emit a warning.

Done.
