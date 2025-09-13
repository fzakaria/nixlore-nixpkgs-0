From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/eduvpn: init
Date: Sat, 13 Sep 2025 11:31:34 +0000
Message-ID: <442485.rc2346429177@nixpkgs.nixlore.dev>
In-Reply-To: <442485.rc2346371108@nixpkgs.nixlore.dev>
References: <442485@nixpkgs.nixlore.dev> <442485.rc2346371108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442485#discussion_r2346429177
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/eduvpn.nix b/nixos/modules/programs/eduvpn.nix
> @@ -0,0 +1,52 @@
> [...]
> +        };
> +      };
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    environment.systemPackages = [ cfg.package ];
> +    programs.openvpn3.enable = true; # eduVPN won't function without an OpenVPN client

I guess I wasn't really that clear, let me try to show what I meant:
https://github.com/user-attachments/assets/bf0d81a4-e412-4347-9272-da0653a47b4c
