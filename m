From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] webcamize: init at 2.0.1
Date: Sun, 22 Feb 2026 09:33:06 +0000
Message-ID: <466081.rc2837451680@nixpkgs.nixlore.dev>
In-Reply-To: <466081.patch.dbee94c36d52@nixpkgs.nixlore.dev>
References: <466081@nixpkgs.nixlore.dev> <466081.patch.dbee94c36d52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466081#discussion_r2837451680
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/webcamize/package.nix b/pkgs/by-name/we/webcamize/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  buildInputs = [
> +    ffmpeg
> +    libgphoto2
> +    kmod
> +  ];
> +
> +  makeFlags = [ "PREFIX=$(out)" ];

Isn't this set by default ? If yes, I guess it could be removed.
