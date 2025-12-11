From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ownserver: init at 0.7.1
Date: Thu, 11 Dec 2025 20:39:04 +0000
Message-ID: <469114.rc2611997957@nixpkgs.nixlore.dev>
In-Reply-To: <469114.rc2611238484@nixpkgs.nixlore.dev>
References: <469114@nixpkgs.nixlore.dev> <469114.rc2611238484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469114#discussion_r2611997957
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ow/ownserver/package.nix b/pkgs/by-name/ow/ownserver/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    owner = "Kumassy";
> +    repo = "ownserver";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-bseDssSMerBlzlCvL3rD3X6ku5qDRYvI1wxq2W7As5k=";
> +  };
> +
> +  cargoLock = {
> +    lockFile = ./Cargo.lock;

Done
