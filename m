From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayle: init at 0.2.1
Date: Tue, 14 Apr 2026 16:54:59 +0000
Message-ID: <503416.rc3081108723@nixpkgs.nixlore.dev>
In-Reply-To: <503416.patch.70946dbcfc05@nixpkgs.nixlore.dev>
References: <503416@nixpkgs.nixlore.dev> <503416.patch.70946dbcfc05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503416#discussion_r3081108723
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wayle/package.nix b/pkgs/by-name/wa/wayle/package.nix
> @@ -0,0 +1,129 @@
> [...]
> +    libxkbcommon.dev
> +    gtk4-layer-shell.dev
> +    gtksourceview5
> +    udev
> +
> +    # for generating libcava bindings
> +    pipewire.dev
> +    fftw.dev

Can we not do this inside nativeBuildInputs?
