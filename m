From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whisp: init at 1.6.1
Date: Thu, 08 Oct 2026 19:51:12 +0000
Message-ID: <542081.rc4223476289@nixpkgs.nixlore.dev>
In-Reply-To: <542081.patch.72e309d088b4@nixpkgs.nixlore.dev>
References: <542081@nixpkgs.nixlore.dev> <542081.patch.72e309d088b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542081#discussion_r4223476289
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/whisp/package.nix b/pkgs/by-name/wh/whisp/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +  meta = {
> +    description = "The Anti-Note for GNOME";
> +    longDescription = ''
> +      The Anti-Note for GNOME.
> +      A fluid, gesture-driven scratchpad designed for absolute speed.
> +    '';
> +    homepage = "https://tanaybhomia.github.io/Whisp/";
> +    license = lib.licenses.gpl3;

Upstream `nix/default.nix` suggests to use `gpl3Only`, but the upstream usage of `Gtk.License.GPL_3_0` and the upstream metainfo suggest `gpl3Plus`. This should be brought up with upstream. In nixpkgs, we should set either `gpl3Only` or `gpl3Plus`. Just `gpl3` is deprecated and insufficient.
