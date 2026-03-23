From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xperifirm: init at 5.8.1
Date: Mon, 23 Mar 2026 07:10:35 +0000
Message-ID: <499538.rc2973259263@nixpkgs.nixlore.dev>
In-Reply-To: <499538.rc2971295598@nixpkgs.nixlore.dev>
References: <499538@nixpkgs.nixlore.dev> <499538.rc2971295598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499538#discussion_r2973259263
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xp/xperifirm/package.nix b/pkgs/by-name/xp/xperifirm/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +    mkdir -p "$out/bin" "$out/lib/xperifirm" "$out/etc/gtk-2.0"
> +    cp "${exe}" "$out/lib/xperifirm"
> +
> +    # Force GTK2 light theme to avoid dark theme readability issues
> +    cat >"$out/etc/gtk-2.0/gtkrc" <<'EOF'
> +    gtk-theme-name = "Adwaita"
> +    gtk-application-prefer-dark-theme = 0
> +    EOF

I don’t know the answer to that question off hand, but since it just a hack anyways…
