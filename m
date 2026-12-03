From: "first-uninteresting-username" <first-uninteresting-username@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slick: init at 2.0.166
Date: Thu, 03 Dec 2026 21:11:27 +0000
Message-ID: <591836.rc4791552779@nixpkgs.nixlore.dev>
In-Reply-To: <591836.rc4780212045@nixpkgs.nixlore.dev>
References: <591836@nixpkgs.nixlore.dev> <591836.rc4780212045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591836#discussion_r4791552779
X-GitHub-Login: first-uninteresting-username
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

Changed the license to gpl+unfree and added a comment. I added sourceProvenance too.
