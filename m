From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] modular-services: add user creation/spec support
Date: Fri, 04 Dec 2026 22:17:32 +0000
Message-ID: <579760.rc4806649766@nixpkgs.nixlore.dev>
In-Reply-To: <579760.rc4491591501@nixpkgs.nixlore.dev>
References: <579760@nixpkgs.nixlore.dev> <579760.rc4491591501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579760#discussion_r4806649766
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/service/systemd/identity.nix b/nixos/modules/system/service/systemd/identity.nix
> @@ -0,0 +1,231 @@
> [...]
> +          else if refIdentity != null then
> +            refIdentity.gids
> +          else
> +            [ ];
> +      };
> +    in
> +    {
> +      _class = "service";

Already talked about, only services need specific user identities.
