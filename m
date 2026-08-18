From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchFromTangled: init
Date: Tue, 18 Aug 2026 13:19:39 +0000
Message-ID: <551110.rc3804407418@nixpkgs.nixlore.dev>
In-Reply-To: <551110.patch.585f28f4dd72@nixpkgs.nixlore.dev>
References: <551110@nixpkgs.nixlore.dev> <551110.patch.585f28f4dd72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551110#discussion_r3804407418
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchtangled/default.nix b/pkgs/build-support/fetchtangled/default.nix
> @@ -0,0 +1,159 @@
> [...]
> +            };
> +          }
> +        else
> +          let
> +            revWithTag = finalAttrs.rev;
> +          in
> +          {
> +            url = "${baseUrl}/archive/${revWithTag}";

Tested

* https://tangled.org/did:plc:jj6ajj6duxnlthwtnob4qyuv/archive/main.tar.gz
* https://tangled.org/did:plc:jj6ajj6duxnlthwtnob4qyuv/archive/v0.6.6.tar.gz
* https://tangled.org/did:plc:jj6ajj6duxnlthwtnob4qyuv/archive/refs/tags/v0.6.6.tar.gz
