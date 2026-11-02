From: "judaew" <judaew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.custom-css: init at unstable-2026-09-14
Date: Mon, 02 Nov 2026 10:34:40 +0000
Message-ID: <581608.rc4441334583@nixpkgs.nixlore.dev>
In-Reply-To: <581608.rc4439000047@nixpkgs.nixlore.dev>
References: <581608@nixpkgs.nixlore.dev> <581608.rc4439000047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581608#discussion_r4441334583
X-GitHub-Login: judaew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/custom-css/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/custom-css/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    (:defaults "custom-css-module.so")
> +  '';
> +
> +  meta = {
> +    description = "Style Emacs's GTK widgets with custom CSS";
> +    homepage = "https://github.com/florommel/custom-css";
> +    platforms = lib.platforms.linux;
> +    license = lib.licenses.gpl3Only;

I looked at the [COPYING](https://github.com/florommel/custom-css/blob/dd980c8494bc4244eaff11bef3e2e62ca7aef5f2/COPYING) and couldn't tell whether it was `gpl3Only` or `gpl3Plus`. It’s clearly indicated in the `custom-css.el` file. Thank you!
