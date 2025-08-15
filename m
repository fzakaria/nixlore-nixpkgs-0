From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jspecify: init at 1.0.0
Date: Fri, 15 Aug 2025 03:40:55 +0000
Message-ID: <433781.rc2278161355@nixpkgs.nixlore.dev>
In-Reply-To: <433781.patch.6098ce731ce1@nixpkgs.nixlore.dev>
References: <433781@nixpkgs.nixlore.dev> <433781.patch.6098ce731ce1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433781#discussion_r2278161355
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/js/jspecify/package.nix b/pkgs/by-name/js/jspecify/package.nix
> @@ -2,6 +2,8 @@
>    lib,
>    stdenvNoCC,
>    fetchMavenArtifact,
> +  jre_minimal,
> +  nix-update-script,

I didn't mean to include this in this commit.
