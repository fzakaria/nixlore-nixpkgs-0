From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosOptionsDoc: remove documentType arg
Date: Sun, 30 Nov 2025 18:58:07 +0000
Message-ID: <460247.rc2574547616@nixpkgs.nixlore.dev>
In-Reply-To: <460247.patch.296801341375@nixpkgs.nixlore.dev>
References: <460247@nixpkgs.nixlore.dev> <460247.patch.296801341375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460247#discussion_r2574547616
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/default.nix b/nixos/lib/make-options-doc/default.nix
> @@ -91,9 +91,8 @@
>    lib,
>    options,
>    transformOptions ? lib.id, # function for additional transformations of the options
> -  documentType ? "appendix",
> -  # TODO deprecate "appendix" in favor of "none"
> -  #      and/or rename function to moduleOptionDoc for clean slate
> +  documentType ? null,
> +  # TODO  rename function to moduleOptionDoc for clean slate

I don't think this is relevant anymore. IIUC it was included as an _alternative_ to deprecating the argument. If we're deprecating and eventually removing it, then this TODO is no longer relevant.
