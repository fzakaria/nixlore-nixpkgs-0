From: "nebkor" <nebkor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jocalsend: init at 1.6.1803
Date: Wed, 20 Aug 2025 16:44:34 +0000
Message-ID: <435106.rc2288749639@nixpkgs.nixlore.dev>
In-Reply-To: <435106.rc2286731734@nixpkgs.nixlore.dev>
References: <435106@nixpkgs.nixlore.dev> <435106.rc2286731734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435106#discussion_r2288749639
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

Hi @Cameo007, thanks for reaching out.

I'm totally cool with adding this to Nix packages/OS! That said, I don't know what license you'd have in mind; I don't want to release under the normal OSS ones like MIT or Apache. "Unfree redistributable" seems like a reasonable description.
