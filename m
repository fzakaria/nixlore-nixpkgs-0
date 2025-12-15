From: "hrrs01" <hrrs01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] urdf-viz: init at 0.46.1
Date: Mon, 15 Dec 2025 18:38:45 +0000
Message-ID: <470290.rc2620447086@nixpkgs.nixlore.dev>
In-Reply-To: <470290.rc2617402689@nixpkgs.nixlore.dev>
References: <470290@nixpkgs.nixlore.dev> <470290.rc2617402689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470290#discussion_r2620447086
X-GitHub-Login: hrrs01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ur/urdf-viz/package.nix b/pkgs/by-name/ur/urdf-viz/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +    {
> +      lockFileContents = fixupLockFile ./Cargo.lock;
> +    };
> +
> +  # Add all buildtime dependencies
> +  nativeBuildInputs = [
> +    autoPatchelfHook
> +  ];

Thanks for the snippet, this is new to me, so I will bring it in as shown here. I am unable to verify this on a system running darwin however, so I guess the next nixpkgs-review will be the first test..
