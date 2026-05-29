From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helmify: init at 0.4.20
Date: Fri, 29 May 2026 11:16:02 +0000
Message-ID: <525507.rc3323944924@nixpkgs.nixlore.dev>
In-Reply-To: <525507.rc3323762308@nixpkgs.nixlore.dev>
References: <525507@nixpkgs.nixlore.dev> <525507.rc3323762308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525507#discussion_r3323944924
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/helmify/package.nix b/pkgs/by-name/he/helmify/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  ldflags = [
> +    "-s"
> +    "-X main.version=${finalAttrs.version}"
> +    "-X main.commit=${finalAttrs.src.tag}"
> +    "-X main.date=19700101"
> +  ];
> +

:+1: Done!
