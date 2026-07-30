From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ratspeak: init at 1.0.25
Date: Thu, 30 Jul 2026 21:45:27 +0000
Message-ID: <547494.rc3686452797@nixpkgs.nixlore.dev>
In-Reply-To: <547494.patch.7490ec4ea4e2@nixpkgs.nixlore.dev>
References: <547494@nixpkgs.nixlore.dev> <547494.patch.7490ec4ea4e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547494#discussion_r3686452797
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/ratspeak/package.nix b/pkgs/by-name/ra/ratspeak/package.nix
> @@ -0,0 +1,118 @@
> [...]
> +  # revision current at the v1.0.25 release date.
> +  rsReticulum = fetchFromGitHub {
> +    owner = "ratspeak";
> +    repo = "rsReticulum";
> +    rev = "17e6107aa8fb9a5b0c2cac2f4fe4b68655593bd8";
> +    hash = "sha256-0HjeGZ57eiz9z9akc+ESdZLAN+/uR9LyNaMLgYiTPO8=";
> +  };
> +  rsLXMF = fetchFromGitHub {

This one is also in nixpkgs.
