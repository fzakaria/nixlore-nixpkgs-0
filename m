From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protopedal: init at 2.5
Date: Sat, 16 Aug 2025 01:14:20 +0000
Message-ID: <432559.rc2280081884@nixpkgs.nixlore.dev>
In-Reply-To: <432559.rc2280048109@nixpkgs.nixlore.dev>
References: <432559@nixpkgs.nixlore.dev> <432559.rc2280048109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432559#discussion_r2280081884
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protopedal/package.nix b/pkgs/by-name/pr/protopedal/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +        protopedal --help
> +        touch $out
> +      '';
> +    };
> +  };
> +
> +  meta = {
> +    description = "Compatibility tool for sim racing pedals and force feedback steering wheels.";

@qzylinra Sorry, I missed that one.
