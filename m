From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnut: init at 1.1
Date: Sat, 29 Aug 2026 05:49:25 +0000
Message-ID: <557061.rc3885738037@nixpkgs.nixlore.dev>
In-Reply-To: <557061.rc3884712642@nixpkgs.nixlore.dev>
References: <557061@nixpkgs.nixlore.dev> <557061.rc3884712642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557061#discussion_r3885738037
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pn/pnut/package.nix b/pkgs/by-name/pn/pnut/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "udem-dlteam";
> +    repo = "pnut";
> +    tag = "pnut-${finalAttrs.version}";
> +    hash = "sha256-q0JoW8Tw25m+Hp9W/LxzC3yt78J1AmeV1G3h41RHIOI=";
> +  };
> +
> +  preInstall = "mkdir -p $out/bin";

i don't disagree
