From: "CodeF53" <CodeF53@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hyprwhspr-rs: init at 0.3.20
Date: Fri, 13 Feb 2026 10:06:51 +0000
Message-ID: <486473.rc2803383357@nixpkgs.nixlore.dev>
In-Reply-To: <486473.rc2798676238@nixpkgs.nixlore.dev>
References: <486473@nixpkgs.nixlore.dev> <486473.rc2798676238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486473#discussion_r2803383357
X-GitHub-Login: CodeF53
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprwhspr-rs/package.nix b/pkgs/by-name/hy/hyprwhspr-rs/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    makeWrapper
> +  ];
> +
> +  buildInputs = [
> +    openssl
> +    alsa-lib
> +    onnxruntime
> +    systemd

`libSystemd` doesnt seem to exist but by searching through existing pkgs I found `systemdMinimal`, which I am switching to
