From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/kavita: improve credential management
Date: Sat, 03 Oct 2026 18:01:35 +0000
Message-ID: <558963.rc4174230715@nixpkgs.nixlore.dev>
In-Reply-To: <558963.patch.81610d49c6b3@nixpkgs.nixlore.dev>
References: <558963@nixpkgs.nixlore.dev> <558963.patch.81610d49c6b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558963#discussion_r4174230715
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/kavita.nix b/nixos/modules/services/web-apps/kavita.nix
> @@ -78,6 +78,16 @@ in
>          };
>        };
>      };
> +
> +    useDefaultEmailTemplates = lib.mkOption {

Do we really need an option for that?
