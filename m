From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos: use a merged /usr layout
Date: Sun, 29 Nov 2026 13:48:40 +0000
Message-ID: <582670.rc4731640377@nixpkgs.nixlore.dev>
In-Reply-To: <582670.rc4728277452@nixpkgs.nixlore.dev>
References: <582670@nixpkgs.nixlore.dev> <582670.rc4728277452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582670#discussion_r4731640377
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-init/src/activate.rs b/pkgs/by-name/ni/nixos-init/src/activate.rs
> @@ -21,6 +23,9 @@ pub fn activate(prefix: &str, toplevel: impl AsRef<Path>, config: &Config) -> Re
>      log::info!("Setting up firmware search paths...");
>      setup_firmware_search_path(&config.firmware)?;
> 
> +    log::info!("Setting up /usr/bin...");
> +    setup_usrbin(prefix)?;

I think this is done now, PTAL!
