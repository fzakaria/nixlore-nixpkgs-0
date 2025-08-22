From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/iso-image: Implement the "Ventoy Compatible" protocol
Date: Fri, 22 Aug 2025 15:17:24 +0000
Message-ID: <435753.rc2294025156@nixpkgs.nixlore.dev>
In-Reply-To: <435753.rc2293747591@nixpkgs.nixlore.dev>
References: <435753@nixpkgs.nixlore.dev> <435753.rc2293747591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435753#discussion_r2294025156
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/ventoy-compat-protocol/src/src/main.rs b/pkgs/by-name/ve/ventoy-compat-protocol/src/src/main.rs
> @@ -0,0 +1,382 @@
> [...]
> +Please fix your Ventoy configuration.
> +
> +See also: https://www.ventoy.net/en/compatible.html
> +"
> +        );
> +    }
> +    Ok(())
> +}

No. This only exists to ensure the protocol is in effect. As long as Ventoy respects the protocol and doesn't install its hook, this error should not occur. i.e. This error is here in case Ventoy bugs out on us.
