From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/wrappers: add more context to enableWrappers description
Date: Thu, 04 Jun 2026 12:38:44 +0000
Message-ID: <527948.rc3356018584@nixpkgs.nixlore.dev>
In-Reply-To: <527948.patch.f59623d1215d@nixpkgs.nixlore.dev>
References: <527948@nixpkgs.nixlore.dev> <527948.patch.f59623d1215d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527948#discussion_r3356018584
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/wrappers/default.nix b/nixos/modules/security/wrappers/default.nix
> @@ -181,8 +181,23 @@ in
> [...]
> +        ::: {.warning}
> +        ONLY DISABLE THIS OPTION IF YOU KNOW WHAT YOU'RE DOING.
> +        :::
> +
> +        A normal interactive NixOS system requires SUID/SGID wrappers (e.g. for
> +        PAM and sudo). Disabling them, thus will lock you out from your system.
> +
> +        Disabling the SUID/SGID binaries is interesting for non-interactive

Maybe "interesting" is a bit too non-technical? I'm not sure as for a more proper word though TBH.
