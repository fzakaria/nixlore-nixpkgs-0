From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feyngame: init at 3.0.0
Date: Mon, 11 Aug 2025 11:12:53 +0000
Message-ID: <432696.rc2266378323@nixpkgs.nixlore.dev>
In-Reply-To: <432696.rc2266353938@nixpkgs.nixlore.dev>
References: <432696@nixpkgs.nixlore.dev> <432696.rc2266353938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432696#discussion_r2266378323
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/feyngame/package.nix b/pkgs/by-name/fe/feyngame/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  '';
> +
> +  nativeBuildInputs = [
> +    git
> +    jdk
> +    desktop-file-utils
> +  ];
> +  buildInputs = [ jre ];

I know. I mean things in other hooks, like patchhooks, installhooks, fixuphooks.
