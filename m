From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openscadPackages.bosl2: init at 2.0.749
Date: Thu, 13 Aug 2026 16:00:48 +0000
Message-ID: <551689.rc3776968591@nixpkgs.nixlore.dev>
In-Reply-To: <551689.rc3765078189@nixpkgs.nixlore.dev>
References: <551689@nixpkgs.nixlore.dev> <551689.rc3765078189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551689#discussion_r3776968591
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/openscad-packages/bosl2/default.nix b/pkgs/development/openscad-packages/bosl2/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "BelfrySCAD";
> +    repo = "BOSL2";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-YUJGllNgkw+w1fzsa8rzxyjKq2ZawrcuoRpqY7rTAxc=";
> +  };
> +

@xoconoch Do you prefer to solve this issue or merge this PR first?
