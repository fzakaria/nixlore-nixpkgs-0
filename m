From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/iso-image: Implement the "Ventoy Compatible" protocol
Date: Fri, 22 Aug 2025 13:30:00 +0000
Message-ID: <435753.rc2293747591@nixpkgs.nixlore.dev>
In-Reply-To: <435753.patch.3f75f322e1c2@nixpkgs.nixlore.dev>
References: <435753@nixpkgs.nixlore.dev> <435753.patch.3f75f322e1c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435753#discussion_r2293747591
X-GitHub-Login: emilazy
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

Does this require users to do manual intervention in their Ventoy configuration to be able to boot the ISO?

If we’re detecting the broken case and encouraging users to do things to prevent it, I’d much prefer using less code to simply advise people to boot with a supported method.
