From: "datosh" <datosh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opkssh: init service
Date: Mon, 04 Aug 2025 17:51:11 +0000
Message-ID: <426493.rc2252214988@nixpkgs.nixlore.dev>
In-Reply-To: <426493.rc2247062372@nixpkgs.nixlore.dev>
References: <426493@nixpkgs.nixlore.dev> <426493.rc2247062372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426493#discussion_r2252214988
X-GitHub-Login: datosh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/opkssh/opkssh.nix b/nixos/modules/services/networking/opkssh/opkssh.nix
> @@ -0,0 +1,171 @@
> [...]
> +          clientId = "206584157355-7cbe4s640tvm7naoludob4ut1emii7sf.apps.googleusercontent.com";
> +          lifetime = "24h";
> +        };
> +        microsoft = {
> +          issuer = "https://login.microsoftonline.com/9188040d-6c67-4c5b-b112-36a304b66dad/v2.0";
> +          clientId = "096ce0a3-5e72-4da8-9c86-12924b294a01";
> +          lifetime = "24h";
> +        };

How common is this in other nixpkgs? 
I don't think these values will change often, best case never. So I don't see any additional maintenance effort by having our own copy of the values.
