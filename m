From: "vunnyso" <vunnyso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opera: init at 121.0.5600.50
Date: Wed, 03 Sep 2025 12:55:30 +0000
Message-ID: <439788.rc2318891376@nixpkgs.nixlore.dev>
In-Reply-To: <439788.rc2318639562@nixpkgs.nixlore.dev>
References: <439788@nixpkgs.nixlore.dev> <439788.rc2318639562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439788#discussion_r2318891376
X-GitHub-Login: vunnyso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opera/package.nix b/pkgs/by-name/op/opera/package.nix
> @@ -0,0 +1,145 @@
> [...]
> +    gtk3
> +    gtk4
> +  ]
> +  ++ lib.optionals proprietaryCodecs [
> +    vivaldi-ffmpeg-codecs
> +  ];
> +
> +  dontWrapQtApps = true;

Addressed.
