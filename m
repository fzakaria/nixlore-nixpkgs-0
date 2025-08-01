From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exegol: 4.3.11 -> 5.1.1
Date: Fri, 01 Aug 2025 16:09:00 +0000
Message-ID: <430154.rc2248353328@nixpkgs.nixlore.dev>
In-Reply-To: <430154.rc2248349488@nixpkgs.nixlore.dev>
References: <430154@nixpkgs.nixlore.dev> <430154.rc2248349488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430154#discussion_r2248353328
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -547,6 +547,13 @@ lib.mapAttrs mkLicense (
> [...]
>      };
>  
> +    exegol = {
> +      fullName = "Exegol Software License (ESL) - Version 1.0";
> +      url = "https://docs.exegol.com/legal/software-license";
> +      free = false;
> +      redistributable = false;
> +    };

Could you please give an example of inline license? I didn't find a related doc in the nixpkgs manual.
