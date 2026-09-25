From: "sinavir" <sinavir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] grist-core: init at 1.7.19
Date: Fri, 25 Sep 2026 12:38:34 +0000
Message-ID: <566754.rc4104553025@nixpkgs.nixlore.dev>
In-Reply-To: <566754.rc4102751115@nixpkgs.nixlore.dev>
References: <566754@nixpkgs.nixlore.dev> <566754.rc4102751115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566754#discussion_r4104553025
X-GitHub-Login: sinavir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grist-core/package.nix b/pkgs/by-name/gr/grist-core/package.nix
> @@ -0,0 +1,241 @@
> [...]
> +      "--ignore-engines"
> +      "--ignore-platform"
> +      "--no-progress"
> +      "--non-interactive"
> +      "--offline"
> +    ];
> +
> +    configurePhase = ''

Ok, I managed to use it. Don't remember why I did not use it
