From: "Dietr1ch" <Dietr1ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] woxi: init at 0.2.0
Date: Fri, 17 Jul 2026 06:06:32 +0000
Message-ID: <540375.rc3600732932@nixpkgs.nixlore.dev>
In-Reply-To: <540375.rc3600469190@nixpkgs.nixlore.dev>
References: <540375@nixpkgs.nixlore.dev> <540375.rc3600469190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540375#discussion_r3600732932
X-GitHub-Login: Dietr1ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/woxi/package.nix b/pkgs/by-name/wo/woxi/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +    curl
> +  ];
> +
> +  # NOTE: `SetDirectory[]` tests look up the $HOME directory.
> +  preCheck = ''
> +    export HOME=$TMPDIR/fake-home
> +    mkdir -p $HOME
> +  '';

I rebased into the current master, so the [diff](https://github.com/NixOS/nixpkgs/compare/7255582299b06ec2ad72f2ad6fc833bf894ac11b..d5ee1a99f46660eea370dca0442df96bf75378ad#diff-50fc8889eae3bdb0ba6eb3e6972bc1a94398ab1326f6a31405168fce4422c1c1) takes a bit to load, so a screenshot might do

https://github.com/user-attachments/assets/be394e1b-990a-46c0-8c74-210e6fbb7ac1
