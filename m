From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yoinks: init at 0.3.1
Date: Thu, 10 Sep 2026 13:40:25 +0000
Message-ID: <560213.rc3979667201@nixpkgs.nixlore.dev>
In-Reply-To: <560213.patch.a62d46f0aef8@nixpkgs.nixlore.dev>
References: <560213@nixpkgs.nixlore.dev> <560213.patch.a62d46f0aef8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560213#discussion_r3979667201
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yo/yoinks/package.nix b/pkgs/by-name/yo/yoinks/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    owner = "pablostanley";
> +    repo = "yoinks";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-CxijcAkRSddWo5hA7Wt0w6ouWFQZAxbLUh5gKJtr3P8=";
> +  };
> +
> +  npmDepsHash = "sha256-PhzO6pKzSO+q1GHes3TQ74X0+sEYEhlbvT9MRHg98fg=";
> +  nativeBuildInputs = [ ffmpeg ];

We should probably use ffmpeg-headless here
