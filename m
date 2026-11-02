From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.custom-css: init at unstable-2026-09-14
Date: Mon, 02 Nov 2026 12:31:31 +0000
Message-ID: <581608.rc4442411195@nixpkgs.nixlore.dev>
In-Reply-To: <581608.rc4439000047@nixpkgs.nixlore.dev>
References: <581608@nixpkgs.nixlore.dev> <581608.rc4439000047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581608#discussion_r4442411195
X-GitHub-Login: jian-lin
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

[License notice][1] is the place to put this "only vs or later" info.

Quoting [RMS][2]:

> The way developers state their choice is in the license notice that goes at the start of each source file. That's where the GPL says the decision is stated.

[1]: https://www.gnu.org/licenses/gpl-howto.html#license-notices
[2]: https://www.gnu.org/licenses/identify-licenses-clearly.html
