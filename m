From: "arntanguy" <arntanguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] magnum: init magnum graphics engine and plugins
Date: Fri, 06 Nov 2026 10:25:30 +0000
Message-ID: <583190.rc4491420424@nixpkgs.nixlore.dev>
In-Reply-To: <583190.rc4486300473@nixpkgs.nixlore.dev>
References: <583190@nixpkgs.nixlore.dev> <583190.rc4486300473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583190#discussion_r4491420424
X-GitHub-Login: arntanguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/magnum-extras/package.nix b/pkgs/by-name/ma/magnum-extras/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  ];
> +
> +  doCheck = true;
> +
> +  # Needed for unit tests trying to use Alsa, which is not available in the sandbox
> +  preCheck = ''
> +    export ALSOFT_DRIVERS=null
> +  '';

Probably a copy-paste mistake, thanks for the catch!
