From: "daneov" <daneov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.kenjutu: init at 0.2.4
Date: Fri, 31 Jul 2026 08:54:19 +0000
Message-ID: <547493.rc3689250931@nixpkgs.nixlore.dev>
In-Reply-To: <547493.rc3687192773@nixpkgs.nixlore.dev>
References: <547493@nixpkgs.nixlore.dev> <547493.rc3687192773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547493#discussion_r3689250931
X-GitHub-Login: daneov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/kenjutu-bin/package.nix b/pkgs/by-name/ke/kenjutu-bin/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    jujutsu
> +  ];
> +  buildInputs = [ openssl ];
> +
> +  # Included because tests write to the $HOME directory
> +  # and afterwards read the files back to verify the result
> +  preCheck = ''
> +    export HOME=$(mktemp -d)

Neat!
