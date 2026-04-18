From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayle: init at 0.2.1
Date: Sat, 18 Apr 2026 18:18:30 +0000
Message-ID: <503416.rc3105616616@nixpkgs.nixlore.dev>
In-Reply-To: <503416.rc3081108723@nixpkgs.nixlore.dev>
References: <503416@nixpkgs.nixlore.dev> <503416.rc3081108723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503416#discussion_r3105616616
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

> Added the comment. I'm not confident enough to report this, as I don't fully understand compilers and the relationships between dependencies.

I have merged this, but you should still report this. Dev outputs of dependencies should not be in the final closure of an application (not a library).
