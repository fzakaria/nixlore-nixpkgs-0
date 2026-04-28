From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-websearch: init at 1.2.7
Date: Tue, 28 Apr 2026 18:25:38 +0000
Message-ID: <499687.rc3156348835@nixpkgs.nixlore.dev>
In-Reply-To: <499687.patch.b5bc87500557@nixpkgs.nixlore.dev>
References: <499687@nixpkgs.nixlore.dev> <499687.patch.b5bc87500557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499687#discussion_r3156348835
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open-websearch/package.nix b/pkgs/by-name/op/open-websearch/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    repo = "open-webSearch";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-ko216HwLEFhVOsyOBTDZNK0MfXL55OFrIM7RR1BRJJM=";
> +  };
> +
> +  npmDepsHash = "sha256-yhWFDXEPvm7HWFOiO3X1YRFYpAT0QeZJuFt65yxu+E0=";
> +
> +  npmBuildScript = "build";

Is this line necessary?
