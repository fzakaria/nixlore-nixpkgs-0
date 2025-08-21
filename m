From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mhabit: init at 1.21.0+118
Date: Thu, 21 Aug 2025 05:02:41 +0000
Message-ID: <426803.rc2289860849@nixpkgs.nixlore.dev>
In-Reply-To: <426803.rc2289716777@nixpkgs.nixlore.dev>
References: <426803@nixpkgs.nixlore.dev> <426803.rc2289716777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426803#discussion_r2289860849
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mh/mhabit/package.nix b/pkgs/by-name/mh/mhabit/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    substituteInPlace pubspec.yaml \
> +      --replace-fail "generate: true" "generate: false"
> +  '';
> +
> +  preBuild = ''
> +    substituteInPlace pubspec.yaml \
> +      --replace-fail "generate: false" "generate: true"
> +  '';

Doesn't seem like it's fixed.  I updated the Nixpkgs pin but it still fails.
