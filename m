From: "nebkor" <nebkor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jocalsend: init at 1.6.1803
Date: Wed, 20 Aug 2025 17:22:36 +0000
Message-ID: <435106.rc2288832622@nixpkgs.nixlore.dev>
In-Reply-To: <435106.rc2286731734@nixpkgs.nixlore.dev>
References: <435106@nixpkgs.nixlore.dev> <435106.rc2286731734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435106#discussion_r2288832622
X-GitHub-Login: nebkor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jo/jocalsend/package.nix b/pkgs/by-name/jo/jocalsend/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    openssl
> +  ];
> +
> +  meta = {
> +    homepage = "https://git.kittencollective.com/nebkor/joecalsend";
> +    description = "Rust terminal client for Localsend";
> +    changelog = "https://git.kittencollective.com/nebkor/joecalsend/releases/tag/${finalAttrs.src.rev}";
> +    license = with lib.licenses; [ asl20 ];

Nice! I hadn't even heard of that site until I got an email letting me know jocalsend was featured :)
