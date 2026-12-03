From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slick: init at 2.0.166
Date: Thu, 03 Dec 2026 05:13:06 +0000
Message-ID: <591836.rc4780212045@nixpkgs.nixlore.dev>
In-Reply-To: <591836.patch.b93af75cc441@nixpkgs.nixlore.dev>
References: <591836@nixpkgs.nixlore.dev> <591836.patch.b93af75cc441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591836#discussion_r4780212045
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slick/package.nix b/pkgs/by-name/sl/slick/package.nix
> @@ -0,0 +1,158 @@
> [...]
> +    })
> +  ];
> +
> +  meta = {
> +    description = "Slack desktop client mod adding plugins and themes";
> +    homepage = "https://slickclient.net/";
> +    changelog = "https://github.com/3kh0/slick/releases/tag/${finalAttrs.src.tag}";
> +    license = lib.licenses.gpl3Only;

I'm not sure if this is a good idea.  Especially since this package is reusing data from slack which is unfree.  Also we probably want to add sourceProvenance?
