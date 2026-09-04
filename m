From: "av-gal" <av-gal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upbrr: init at 0.4.0
Date: Fri, 04 Sep 2026 07:22:10 +0000
Message-ID: <557438.rc3931807524@nixpkgs.nixlore.dev>
In-Reply-To: <557438.rc3931536626@nixpkgs.nixlore.dev>
References: <557438@nixpkgs.nixlore.dev> <557438.rc3931536626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557438#discussion_r3931807524
X-GitHub-Login: av-gal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upbrr/package.nix b/pkgs/by-name/up/upbrr/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +    '';
> +  });
> +
> +  vendorHash = "sha256-fbqCCmSPfjtwyUituQ/wXvsm6Xs6QyJjvKOlpuPkr3w=";
> +
> +  buildInputs = [ ffmpeg ];
> +  nativeBuildInputs = [ makeWrapper ];
> +

I've opened a PR upstream for the last two failing tests: https://github.com/autobrr/upbrr/pull/431. Maybe just disable them for now though.
