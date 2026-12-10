From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/znc: add maintainers, password tip
Date: Thu, 10 Dec 2026 13:51:29 +0000
Message-ID: <86226.rc4873340564@nixpkgs.nixlore.dev>
In-Reply-To: <86226.rc4856036290@nixpkgs.nixlore.dev>
References: <86226@nixpkgs.nixlore.dev> <86226.rc4856036290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86226#discussion_r4873340564
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/znc/default.nix b/nixos/modules/services/networking/znc/default.nix
> @@ -173,6 +177,8 @@ in
>                    "##linux" = { Disabled = true; };
>                  };
>                };
> +              # generate password with
> +              # nix-shell -p znc --run "znc --makepass"

Split into 3 commits.
